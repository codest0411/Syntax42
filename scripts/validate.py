"""Validate Syntax42 polyglot source files, Linguist mappings, and runtime checks."""
from __future__ import annotations

import argparse
import ast
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET
from collections import Counter, defaultdict
from pathlib import Path

try:
    import yaml
except ImportError:
    yaml = None


ROOT = Path(__file__).resolve().parent.parent


def find_tool(*candidates: str) -> str | None:
    for c in candidates:
        p = Path(c)
        if p.is_file():
            return str(p)
        found = shutil.which(c)
        if found:
            return found
    return None


def validate_syntax_and_runtime(root: Path, catalog: list) -> dict:
    """Run available local compilers/interpreters/parsers on supported languages."""
    python_exe = find_tool(
        sys.executable,
        r"C:\Users\chira\AppData\Local\Python\bin\python.exe",
        "python3",
        "python",
    )
    node_exe = find_tool(r"C:\Program Files\nodejs\node.exe", "node")
    javac_exe = find_tool(r"C:\Program Files\Eclipse Adoptium\jdk-25.0.2.10-hotspot\bin\javac.exe", "javac")
    java_exe = find_tool(r"C:\Program Files\Eclipse Adoptium\jdk-25.0.2.10-hotspot\bin\java.exe", "java")
    php_exe = find_tool(r"D:\wampp64\bin\php\php8.2.29\php.exe", "php")
    perl_exe = find_tool(r"C:\Program Files\Git\usr\bin\perl.exe", "perl")
    sh_exe = find_tool(r"C:\Program Files\Git\bin\sh.exe", "sh")
    bash_exe = find_tool(r"C:\Program Files\Git\usr\bin\bash.exe", "bash")
    awk_exe = find_tool(r"C:\Program Files\Git\usr\bin\awk.exe", "awk")
    sed_exe = find_tool(r"C:\Program Files\Git\usr\bin\sed.exe", "sed")
    pwsh_exe = find_tool("pwsh", r"C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe", "powershell")
    dart_exe = find_tool(
        r"D:\flutter_stable\flutter\bin\cache\dart-sdk\bin\dart.exe",
        r"D:\flutter_stable\flutter\bin\dart.bat",
        "dart",
    )
    dotnet_exe = find_tool(r"C:\Program Files\dotnet\dotnet.exe", "dotnet")
    cmd_exe = find_tool("cmd.exe", r"C:\Windows\System32\cmd.exe")
    cscript_exe = find_tool("cscript.exe", r"C:\Windows\System32\cscript.exe")

    results: dict[str, dict] = {}
    with tempfile.TemporaryDirectory() as tmpdir:
        tmp = Path(tmpdir)
        for row in catalog:
            name, rel_path = row[0], row[1]
            fpath = root / rel_path
            text = fpath.read_text(encoding="utf8")

            status = "untested"
            detail = "No local compiler/interpreter configured"
            tool = None

            try:
                if name == "Python":
                    tool = "python.ast + exec"
                    ast.parse(text, filename=str(fpath))
                    if python_exe:
                        r = subprocess.run([python_exe, str(fpath)], capture_output=True, text=True, timeout=15)
                        if r.returncode != 0:
                            raise RuntimeError(r.stderr.strip() or r.stdout.strip())
                    status, detail = "passed", "AST parsed and executed cleanly"

                elif name == "JavaScript" and node_exe:
                    tool = "node --check + run"
                    tfile = tmp / "score.mjs"
                    tfile.write_text(text, encoding="utf8")
                    r = subprocess.run([node_exe, "--check", str(tfile)], capture_output=True, text=True, timeout=15)
                    if r.returncode != 0:
                        r2 = subprocess.run([node_exe, "--check", str(fpath)], capture_output=True, text=True, timeout=15)
                        if r2.returncode != 0:
                            raise RuntimeError(r2.stderr.strip())
                    status, detail = "passed", "Node.js syntax check passed"

                elif name == "PHP" and php_exe:
                    tool = "php -l"
                    r = subprocess.run([php_exe, "-l", str(fpath)], capture_output=True, text=True, timeout=15)
                    if r.returncode != 0:
                        raise RuntimeError(r.stderr.strip() or r.stdout.strip())
                    status, detail = "passed", "PHP lint passed"

                elif name == "Perl" and perl_exe:
                    tool = "perl -c"
                    r = subprocess.run([perl_exe, "-c", str(fpath)], capture_output=True, text=True, timeout=15)
                    if r.returncode != 0:
                        raise RuntimeError(r.stderr.strip() or r.stdout.strip())
                    status, detail = "passed", "Perl syntax check passed"

                elif name == "Shell" and sh_exe:
                    tool = "sh -n"
                    r = subprocess.run([sh_exe, "-n", str(fpath)], capture_output=True, text=True, timeout=15)
                    if r.returncode != 0:
                        raise RuntimeError(r.stderr.strip())
                    status, detail = "passed", "POSIX sh syntax check passed"

                elif name in {"Gentoo Ebuild", "Gentoo Eclass", "OpenRC runscript"} and bash_exe:
                    tool = "bash -n"
                    r = subprocess.run([bash_exe, "-n", str(fpath)], capture_output=True, text=True, timeout=15)
                    if r.returncode != 0:
                        raise RuntimeError(r.stderr.strip())
                    status, detail = "passed", "Bash syntax check passed"

                elif name == "Awk" and awk_exe:
                    tool = "awk -f"
                    r = subprocess.run([awk_exe, "-f", str(fpath)], input="", capture_output=True, text=True, timeout=15)
                    if r.returncode != 0:
                        raise RuntimeError(r.stderr.strip())
                    status, detail = "passed", "Awk executed cleanly"

                elif name == "sed" and sed_exe:
                    tool = "sed -f"
                    r = subprocess.run([sed_exe, "-f", str(fpath)], input="42\n", capture_output=True, text=True, timeout=15)
                    if r.returncode != 0:
                        raise RuntimeError(r.stderr.strip())
                    status, detail = "passed", "sed script executed cleanly"

                elif name == "PowerShell" and pwsh_exe:
                    tool = "powershell Parser"
                    ps_cmd = (
                        "$err=$null; "
                        f"[System.Management.Automation.Language.Parser]::ParseFile('{str(fpath)}',[ref]$null,[ref]$err) | Out-Null; "
                        "if ($err.Count -gt 0) { $err | ForEach-Object { Write-Error $_.Message }; exit 1 }"
                    )
                    r = subprocess.run([pwsh_exe, "-NoProfile", "-Command", ps_cmd], capture_output=True, text=True, timeout=15)
                    if r.returncode != 0:
                        raise RuntimeError(r.stderr.strip())
                    status, detail = "passed", "PowerShell AST parser passed"

                elif name == "Java" and javac_exe:
                    tool = "javac"
                    jdir = tmp / "java_test"
                    jdir.mkdir(exist_ok=True)
                    m = re.search(r"public\s+class\s+([A-Za-z_][A-Za-z0-9_]*)", text)
                    cls_name = m.group(1) if m else "Score"
                    jfile = jdir / f"{cls_name}.java"
                    jfile.write_text(text, encoding="utf8")
                    r = subprocess.run([javac_exe, "-d", str(jdir), str(jfile)], capture_output=True, text=True, timeout=30)
                    if r.returncode != 0:
                        raise RuntimeError(r.stderr.strip())
                    if java_exe and "public static void main" in text:
                        r2 = subprocess.run([java_exe, "-cp", str(jdir), cls_name], capture_output=True, text=True, timeout=15)
                        if r2.returncode != 0:
                            raise RuntimeError(r2.stderr.strip())
                    status, detail = "passed", "javac compilation passed"

                elif name == "Dart" and dart_exe:
                    tool = "dart run + analyze"
                    ddir = tmp / "dart_test"
                    ddir.mkdir(exist_ok=True)
                    (ddir / "pubspec.yaml").write_text("name: syntax42_test\nenvironment:\n  sdk: '>=3.0.0 <4.0.0'\n", encoding="utf8")
                    dfile = ddir / "score.dart"
                    dfile.write_text(text, encoding="utf8")
                    r = subprocess.run([dart_exe, "run", "--suppress-analytics", str(dfile)], capture_output=True, text=True, timeout=60)
                    if r.returncode != 0:
                        raise RuntimeError(r.stderr.strip() or r.stdout.strip())
                    status, detail = "passed", "dart run passed"

                elif name == "TypeScript" and node_exe:
                    tool = "node"
                    r = subprocess.run([node_exe, str(fpath)], capture_output=True, text=True, timeout=15)
                    if r.returncode != 0:
                        raise RuntimeError(r.stderr.strip() or r.stdout.strip())
                    status, detail = "passed", "Node.js TypeScript execution passed"

                elif name == "NumPy" and python_exe:
                    tool = "python"
                    r = subprocess.run([python_exe, str(fpath)], capture_output=True, text=True, timeout=15)
                    if r.returncode != 0:
                        raise RuntimeError(r.stderr.strip() or r.stdout.strip())
                    status, detail = "passed", "NumPy script executed cleanly"

                elif name == "Batchfile" and cmd_exe:
                    tool = "cmd /c"
                    r = subprocess.run([cmd_exe, "/c", str(fpath)], capture_output=True, text=True, timeout=15)
                    if r.returncode != 0:
                        raise RuntimeError(r.stderr.strip() or r.stdout.strip())
                    status, detail = "passed", "Batchfile executed cleanly"

                elif name == "VBScript" and cscript_exe:
                    tool = "cscript //nologo"
                    r = subprocess.run([cscript_exe, "//nologo", str(fpath)], capture_output=True, text=True, timeout=15)
                    if r.returncode != 0:
                        raise RuntimeError(r.stderr.strip() or r.stdout.strip())
                    status, detail = "passed", "VBScript executed cleanly"

                elif name in {"LabVIEW", "JetBrains MPS", "XSLT", "XProc", "Csound Document", "Genshi"}:
                    tool = "xml.etree.ElementTree"
                    ET.fromstring(text)
                    status, detail = "passed", "Well-formed XML validated"

                elif name == "Max":
                    tool = "json.loads"
                    json.loads(text)
                    status, detail = "passed", "Valid JSON patcher validated"

                elif name in {"Kaitai Struct", "Common Workflow Language", "DenizenScript"} and yaml is not None:
                    tool = "yaml.safe_load"
                    yaml.safe_load(text)
                    status, detail = "passed", "Valid YAML validated"

            except Exception as exc:
                status = "failed"
                detail = str(exc)[:300]

            results[name] = {"path": rel_path, "status": status, "tool": tool, "detail": detail}

    # Optional dotnet sanity check for C#, F#, VB.NET if not too slow
    if dotnet_exe:
        for lang_name, ext, proj_ext, pkg_tmpl in [
            ("C#", ".cs", "csproj", '<Project Sdk="Microsoft.NET.Sdk"><PropertyGroup><OutputType>Exe</OutputType><TargetFramework>net8.0</TargetFramework><ImplicitUsings>enable</ImplicitUsings></PropertyGroup></Project>'),
            ("F#", ".fs", "fsproj", '<Project Sdk="Microsoft.NET.Sdk"><PropertyGroup><OutputType>Exe</OutputType><TargetFramework>net8.0</TargetFramework></PropertyGroup><ItemGroup><Compile Include="Program.fs" /></ItemGroup></Project>'),
            ("Visual Basic .NET", ".vb", "vbproj", '<Project Sdk="Microsoft.NET.Sdk"><PropertyGroup><OutputType>Exe</OutputType><TargetFramework>net8.0</TargetFramework><RootNamespace>Syntax42</RootNamespace></PropertyGroup></Project>'),
        ]:
            row = next((r for r in catalog if r[0] == lang_name), None)
            if row and os.environ.get("SYNTAX42_SKIP_DOTNET") != "1":
                with tempfile.TemporaryDirectory() as dtmp:
                    dp = Path(dtmp)
                    (dp / f"test.{proj_ext}").write_text(pkg_tmpl, encoding="utf8")
                    src_name = "Program.fs" if lang_name == "F#" else f"Program{ext}"
                    (dp / src_name).write_text((root / row[1]).read_text("utf8"), encoding="utf8")
                    r = subprocess.run([dotnet_exe, "build", "--nologo", "-v", "q"], cwd=dp, capture_output=True, text=True, timeout=60)
                    if r.returncode == 0:
                        results[lang_name] = {"path": row[1], "status": "passed", "tool": "dotnet build", "detail": "dotnet build passed"}
                    else:
                        results[lang_name] = {"path": row[1], "status": "failed", "tool": "dotnet build", "detail": (r.stdout + r.stderr)[:300]}

    return results


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--languages-yml", type=Path, default=ROOT / "scripts" / "languages.yml")
    parser.add_argument("--run-linguist", action="store_true", help="Run github-linguist CLI if installed")
    parser.add_argument("--skip-runtime", action="store_true")
    args = parser.parse_args()

    catalog = json.loads((ROOT / "catalog.json").read_text(encoding="utf8"))
    langs = yaml.safe_load(args.languages_yml.read_text(encoding="utf8")) if (yaml and args.languages_yml.exists()) else {}

    prog_langs = {k: v for k, v in langs.items() if v.get("type") == "programming"}
    catalog_names = [row[0] for row in catalog]

    empty_files = []
    hashes = defaultdict(list)
    ext_mismatches = []
    bytes_by_lang = {}
    bytes_by_group = Counter()
    grouped_languages = []

    for row in catalog:
        name, rel_path = row[0], row[1]
        p = ROOT / rel_path
        if not p.exists():
            raise FileNotFoundError(f"Missing catalog file: {rel_path}")
        raw = p.read_bytes()
        if len(raw.strip()) == 0:
            empty_files.append(rel_path)
        norm_hash = hashlib.sha256(p.read_text(encoding="utf8").strip().encode("utf8")).hexdigest()
        hashes[norm_hash].append(name)
        bytes_by_lang[name] = len(raw)

        meta = langs.get(name, {})
        parent = meta.get("group") or name
        bytes_by_group[parent] += len(raw)
        if meta.get("group"):
            grouped_languages.append({"language": name, "group": meta["group"]})

        yml_exts = meta.get("extensions", [])
        yml_fnames = meta.get("filenames", [])
        if yml_exts or yml_fnames:
            fname = p.name
            if not (fname in yml_fnames or any(fname.lower().endswith(e.lower()) for e in yml_exts)):
                ext_mismatches.append({"language": name, "path": rel_path, "expected_exts": yml_exts, "expected_filenames": yml_fnames})

    duplicates = [names for names in hashes.values() if len(names) > 1]

    # Validate .gitattributes mappings
    alias_index = {}
    for name, meta in langs.items():
        default_alias = re.sub(r"\s", "-", name.lower())
        for a in [default_alias] + (meta.get("aliases") or []):
            alias_index[a.lower()] = name

    invalid_gitattributes = []
    gitattr_entries = 0
    for line in (ROOT / ".gitattributes").read_text(encoding="utf8").splitlines():
        s = line.strip()
        if not s or s.startswith("#") or "linguist-language=" not in s:
            continue
        gitattr_entries += 1
        val = s.split("linguist-language=", 1)[1].split()[0]
        if langs and val.lower() not in alias_index:
            invalid_gitattributes.append({"line": s, "value": val})

    # Include non-deck detectable source files in byte estimate
    app_bytes = {}
    for rel, lang_label in [
        ("game.html", "HTML"),
        ("web/styles.css", "CSS"),
        ("web/app.js", "JavaScript"),
        ("build.py", "Python"),
        ("scripts/validate.py", "Python"),
    ]:
        fp = ROOT / rel
        if fp.exists():
            sz = fp.stat().st_size
            app_bytes[rel] = {"language": lang_label, "bytes": sz}
            bytes_by_group[lang_label] += sz

    total_detectable_bytes = sum(bytes_by_group.values())
    estimated_shares = [
        {
            "language": k,
            "bytes": v,
            "percent": round((v / total_detectable_bytes) * 100, 4) if total_detectable_bytes else 0.0,
        }
        for k, v in bytes_by_group.most_common()
    ]

    linguist_cli_output = None
    if args.run_linguist and shutil.which("github-linguist"):
        r = subprocess.run(["github-linguist", "--json"], cwd=ROOT, capture_output=True, text=True, timeout=60)
        if r.returncode == 0:
            linguist_cli_output = json.loads(r.stdout)

    runtime_results = {} if args.skip_runtime else validate_syntax_and_runtime(ROOT, catalog)
    passed = [k for k, v in runtime_results.items() if v["status"] == "passed"]
    failed = [k for k, v in runtime_results.items() if v["status"] == "failed"]
    untested = [k for k, v in runtime_results.items() if v["status"] == "untested"]

    missing_prog = sorted(set(prog_langs) - set(catalog_names)) if prog_langs else []
    extra_prog = sorted(set(catalog_names) - set(prog_langs)) if prog_langs else []

    report = {
        "official_programming_languages": len(prog_langs) if prog_langs else len(catalog),
        "implemented_programming_languages": len(catalog),
        "total_deck_files": len(catalog),
        "total_deck_bytes": sum(bytes_by_lang.values()),
        "total_detectable_bytes": total_detectable_bytes,
        "missing_programming_languages": missing_prog,
        "extra_programming_languages": extra_prog,
        "empty_files": empty_files,
        "duplicate_groups": duplicates,
        "extension_mismatches": ext_mismatches,
        "gitattributes_language_rules": gitattr_entries,
        "invalid_gitattributes": invalid_gitattributes,
        "grouped_under_parent_count": len(grouped_languages),
        "grouped_languages": grouped_languages,
        "estimated_top_languages": estimated_shares[:30],
        "estimated_distinct_detected_groups": len(bytes_by_group),
        "app_source_bytes": app_bytes,
        "runtime_validation": {
            "passed_count": len(passed),
            "failed_count": len(failed),
            "untested_count": len(untested),
            "passed": passed,
            "failed": {k: runtime_results[k] for k in failed},
        },
        "linguist_cli": linguist_cli_output,
    }

    (ROOT / "reports").mkdir(exist_ok=True)
    (ROOT / "reports" / "verification_report.json").write_text(
        json.dumps(report, indent=2, ensure_ascii=False) + "\n",
        encoding="utf8",
        newline="\n",
    )

    md_lines = [
        "# Syntax42 Local Verification Report",
        "",
        f"- Official Linguist programming languages: **{report['official_programming_languages']}**",
        f"- Implemented programming languages: **{report['implemented_programming_languages']}**",
        f"- Empty files: **{len(empty_files)}**",
        f"- Duplicate file contents: **{len(duplicates)}**",
        f"- Extension mismatches: **{len(ext_mismatches)}**",
        f"- Invalid `.gitattributes` mappings: **{len(invalid_gitattributes)}**",
        f"- Total deck bytes: **{report['total_deck_bytes']}**",
        f"- Total estimated detectable bytes: **{total_detectable_bytes}**",
        f"- Distinct parent-grouped languages: **{len(bytes_by_group)}** ({len(grouped_languages)} grouped under parents)",
        f"- Local runtime/syntax checks: **{len(passed)} passed**, **{len(failed)} failed**, **{len(untested)} untested**",
        "",
        "## Top Estimated Language Shares",
        "",
        "| Language | Bytes | Estimated Share |",
        "| --- | ---: | ---: |",
    ]
    for item in estimated_shares[:20]:
        md_lines.append(f"| {item['language']} | {item['bytes']} | {item['percent']}% |")
    if failed:
        md_lines.extend(["", "## Failed Checks", ""])
        for k in failed:
            md_lines.append(f"- **{k}** (`{runtime_results[k]['path']}`): {runtime_results[k]['detail']}")

    (ROOT / "reports" / "verification_report.md").write_text("\n".join(md_lines) + "\n", encoding="utf8", newline="\n")

    print(
        f"Validated {len(catalog)} languages | empty={len(empty_files)} | "
        f"dups={len(duplicates)} | ext_err={len(ext_mismatches)} | "
        f"attr_err={len(invalid_gitattributes)} | passed={len(passed)} | failed={len(failed)}"
    )
    if empty_files or duplicates or ext_mismatches or invalid_gitattributes or missing_prog or failed:
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
