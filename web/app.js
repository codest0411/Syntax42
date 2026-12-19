(() => {
  "use strict";

  const cards = Array.isArray(window.SYNTAX42_CARDS) ? window.SYNTAX42_CARDS : [];
  const STORAGE_KEY = "syntax42_progress_v2";
  const BEGINNER_NAMES = new Set([
    "Python", "JavaScript", "TypeScript", "Java", "C", "C++", "C#", "Go", "Rust",
    "Ruby", "PHP", "Swift", "Kotlin", "Dart", "SQLPL", "TSQL", "Shell", "PowerShell",
    "Scala", "R", "Lua", "Perl", "Haskell", "Elixir", "Julia", "MATLAB", "Visual Basic .NET"
  ]);

  const ACHIEVEMENTS = [
    { id: "first_42", name: "First 42", desc: "Answer your first question correctly", check: s => s.totalCorrect >= 1 },
    { id: "streak_5", name: "Hot Streak", desc: "Reach a 5-answer streak", check: s => s.bestStreak >= 5 },
    { id: "streak_15", name: "Polyglot Streak", desc: "Reach a 15-answer streak", check: s => s.bestStreak >= 15 },
    { id: "xp_500", name: "500 XP Club", desc: "Earn at least 500 total XP", check: s => s.xp >= 500 },
    { id: "perfect_round", name: "Flawless 10", desc: "Score 10/10 in a full round", check: s => s.perfectRounds >= 1 },
    { id: "daily_done", name: "Daily Devotee", desc: "Complete a Daily Coding Challenge", check: s => s.dailyCompleted >= 1 },
    { id: "explorer_all", name: "Mode Switcher", desc: "Play at least 20 questions across modes", check: s => s.totalAnswered >= 20 },
    { id: "bug_hunter", name: "Bug Hunter", desc: "Solve 3 Find-the-Error challenges", check: s => (s.modeCorrect.error || 0) >= 3 }
  ];

  const OUTPUT_BANK = [
    {
      title: "6 * 7 & Even Check",
      lang: "Python",
      code: "score = 6 * 7\nprint(f'{score}:{\"even\" if score % 2 == 0 else \"odd\"}')",
      answer: "42:even",
      distractors: ["42:odd", "49:odd", "13:odd"]
    },
    {
      title: "Fibonacci(7)",
      lang: "JavaScript",
      code: "const fib = n => n <= 1 ? n : fib(n - 1) + fib(n - 2);\nconsole.log(fib(7));",
      answer: "13",
      distractors: ["8", "21", "14"]
    },
    {
      title: "Factorial(5) + 42",
      lang: "Ruby",
      code: "def fact(n) = n <= 1 ? 1 : n * fact(n - 1)\nputs fact(5) + 42",
      answer: "162",
      distractors: ["120", "66", "142"]
    },
    {
      title: "GCD(84, 42)",
      lang: "Go",
      code: "func gcd(a, b int) int {\n  for b != 0 { a, b = b, a%b }\n  return a\n}\n// gcd(84, 126) = ?",
      answer: "42",
      distractors: ["21", "14", "84"]
    },
    {
      title: "Binary to Decimal",
      lang: "Rust",
      code: "let bits = \"101010\";\nlet val = i32::from_str_radix(bits, 2).unwrap();\nprintln!(\"{val}\");",
      answer: "42",
      distractors: ["21", "44", "38"]
    },
    {
      title: "Prime Check",
      lang: "C",
      code: "int is_prime(int n){ if(n<2) return 0; for(int i=2;i*i<=n;i++) if(n%i==0) return 0; return 1; }\n// is_prime(42) + is_prime(43)",
      answer: "1",
      distractors: ["2", "0", "42"]
    },
    {
      title: "String Reverse & Palindrome",
      lang: "PHP",
      code: "$s = strrev('syntax42');\necho substr($s, 0, 2);",
      answer: "24",
      distractors: ["42", "sy", "xs"]
    },
    {
      title: "Celsius to Fahrenheit",
      lang: "Dart",
      code: "double cToF(double c) => c * 9 / 5 + 32;\nprint(cToF(5).round());",
      answer: "41",
      distractors: ["42", "37", "45"]
    },
    {
      title: "Array Min & Max",
      lang: "Kotlin",
      code: "val nums = listOf(42, 7, 99, 6, 15)\nprintln(\"${nums.min()}-${nums.max()}\")",
      answer: "6-99",
      distractors: ["7-42", "6-42", "15-99"]
    },
    {
      title: "Character Frequency",
      lang: "Elixir",
      code: "\"syntax42\" |> String.graphemes() |> Enum.frequencies() |> Map.get(\"4\")",
      answer: "1",
      distractors: ["2", "0", "4"]
    },
    {
      title: "Simple Calculator",
      lang: "Lua",
      code: "local function calc(a, op, b)\n  if op == '*' then return a * b end\n  return a + b\nend\nprint(calc(6, '*', 7))",
      answer: "42",
      distractors: ["13", "49", "36"]
    },
    {
      title: "Sorting Slice",
      lang: "Swift",
      code: "let arr = [42, 3, 19, 7].sorted()\nprint(arr[1])",
      answer: "7",
      distractors: ["3", "19", "42"]
    }
  ];

  const ERROR_BANK = [
    {
      lang: "Python",
      code: "def is_prime(n):\n    if n < 2:\n        return False\n    for i in range(2, n):\n        if n % i = 0:\n            return False\n    return True",
      answer: "Line 5 uses assignment '=' instead of equality '=='",
      distractors: [
        "Line 2 should use 'n <= 1' or it crashes on 0",
        "Line 4 range(2, n) misses divisor 2",
        "Line 7 returns True inside the loop"
      ]
    },
    {
      lang: "C",
      code: "int factorial(int n) {\n    if (n == 0) return 1;\n    return n * factorial(n);\n}",
      answer: "Line 3 recurses with factorial(n) instead of factorial(n - 1), causing infinite recursion",
      distractors: [
        "Line 2 base case returns 1 instead of 0",
        "Line 1 return type must be void",
        "Line 3 multiplication overflows at n = 2"
      ]
    },
    {
      lang: "JavaScript",
      code: "function sortNums(arr) {\n  return arr.slice().sort();\n}\n// sortNums([42, 7, 100])",
      answer: "Array.prototype.sort() without a comparator sorts numbers lexicographically ([100, 42, 7])",
      distractors: [
        "arr.slice() mutates the original array in place",
        "sort() requires at least 4 elements",
        "Numbers cannot be stored inside JS arrays"
      ]
    },
    {
      lang: "Go",
      code: "func cToF(c float64) float64 {\n    return c * (9 / 5) + 32\n}",
      answer: "Integer division 9 / 5 evaluates to 1 instead of 1.8",
      distractors: [
        "float64 cannot multiply integer literals",
        "Go functions require 'return;' on a separate line",
        "32 must be subtracted instead of added"
      ]
    },
    {
      lang: "Rust",
      code: "fn gcd(mut a: u32, mut b: u32) -> u32 {\n    while b > 0 {\n        let t = a % b;\n        a = b;\n        b = t;\n    }\n    a;\n}",
      answer: "Trailing semicolon on 'a;' makes the function return () instead of u32",
      distractors: [
        "Parameters cannot be marked 'mut' in Rust",
        "The % operator does not work on u32",
        "while loops require parentheses around conditions"
      ]
    },
    {
      lang: "Java",
      code: "boolean isPalindrome(String s) {\n    String rev = new StringBuilder(s).reverse().toString();\n    return s == rev;\n}",
      answer: "Line 3 compares String references with '==' instead of '.equals()'",
      distractors: [
        "StringBuilder.reverse() does not return a StringBuilder",
        "s cannot be passed to StringBuilder constructor",
        "boolean methods cannot return expressions"
      ]
    },
    {
      lang: "Bash",
      code: "score = $((6 * 7))\necho \"$score\"",
      answer: "Spaces around '=' in variable assignment ('score = ...') cause Bash to run 'score' as a command",
      distractors: [
        "$((6 * 7)) is invalid arithmetic syntax in Bash",
        "echo cannot expand double-quoted variables",
        "6 * 7 must use 'expr' in all shells"
      ]
    },
    {
      lang: "SQL",
      code: "SELECT lang, COUNT(*) AS total\nFROM clues\nWHERE COUNT(*) > 1;",
      answer: "Aggregate COUNT(*) cannot be filtered in WHERE; it requires GROUP BY and HAVING",
      distractors: [
        "COUNT(*) cannot be aliased with AS",
        "Semicolons are invalid at the end of SELECT",
        "WHERE must appear before FROM"
      ]
    }
  ];

  const SYNTAX_BANK = [
    {
      lang: "Rust",
      prompt: "Which snippet is valid Rust for defining and printing 6 * 7?",
      answer: "fn main() { let score = 6 * 7; println!(\"{score}\"); }",
      distractors: [
        "func main() { let score = 6 * 7; println(score) }",
        "def main(): score = 6 * 7; print(score)",
        "fn main() -> void { var score := 6 * 7; printf(score); }"
      ]
    },
    {
      lang: "Go",
      prompt: "Which snippet is valid Go for declaring a function returning 42?",
      answer: "func answer() int { return 6 * 7 }",
      distractors: [
        "function answer(): int { return 6 * 7; }",
        "fn answer() -> i32 { return 6 * 7 }",
        "def answer() int => 6 * 7"
      ]
    },
    {
      lang: "Haskell",
      prompt: "Which snippet is valid Haskell for factorial?",
      answer: "fact :: Int -> Int\nfact 0 = 1\nfact n = n * fact (n - 1)",
      distractors: [
        "fn fact(n: Int) -> Int = if n == 0 then 1 else n * fact(n-1)",
        "fact(0) -> 1; fact(N) -> N * fact(N - 1).",
        "let fact n = match n with | 0 -> 1 | _ -> n * fact (n - 1)"
      ]
    },
    {
      lang: "Elixir",
      prompt: "Which snippet is valid Elixir for checking even or odd?",
      answer: "def even_label(n), do: if rem(n, 2) == 0, do: :even, else: :odd",
      distractors: [
        "fun evenLabel n = if n mod 2 = 0 then \"even\" else \"odd\"",
        "def even_label(n): return 'even' if n % 2 == 0 else 'odd'",
        "proc evenLabel(n: int): string = if n mod 2 == 0: \"even\" else: \"odd\""
      ]
    },
    {
      lang: "Zig",
      prompt: "Which snippet is valid Zig for computing GCD?",
      answer: "fn gcd(x: u32, y: u32) u32 {\n    var a = x;\n    var b = y;\n    while (b != 0) { const t = a % b; a = b; b = t; }\n    return a;\n}",
      distractors: [
        "func gcd(x: u32, y: u32) -> u32 { while b != 0 { ... } }",
        "def gcd(x, y): while y: x, y = y, x % y; return x",
        "fn gcd(u32 x, u32 y) { mut a = x; return a; }"
      ]
    },
    {
      lang: "OCaml",
      prompt: "Which snippet is valid OCaml for recursive Fibonacci?",
      answer: "let rec fib n = if n <= 1 then n else fib (n - 1) + fib (n - 2)",
      distractors: [
        "let fib n = match n with 0 -> 0 | 1 -> 1 | _ -> fib(n-1) + fib(n-2)",
        "def rec fib(n) = if (n <= 1) n else fib(n-1) + fib(n-2)",
        "fib n = if n <= 1 then n else fib (n - 1) + fib (n - 2)"
      ]
    },
    {
      lang: "PowerShell",
      prompt: "Which snippet is valid PowerShell for checking if 42 is even?",
      answer: "$score = 6 * 7; if ($score % 2 -eq 0) { Write-Output 'even' }",
      distractors: [
        "score = 6 * 7; if (score % 2 == 0) { echo 'even' }",
        "$score := 6 * 7; if ($score % 2 === 0) then Write-Output 'even'",
        "let $score = 6 * 7; if $score mod 2 -eq 0: echo even"
      ]
    },
    {
      lang: "Clojure",
      prompt: "Which snippet is valid Clojure for computing 6 * 7?",
      answer: "(defn answer [] (* 6 7))",
      distractors: [
        "(defun answer () (* 6 7))",
        "(define (answer) (* 6 7))",
        "defn answer() -> (* 6 7)"
      ]
    }
  ];

  const THEMES = ["synthwave", "volt", "solar", "paper"];

  const defaultState = () => ({
    theme: "synthwave",
    sound: true,
    xp: 0,
    streak: 0,
    bestStreak: 0,
    totalAnswered: 0,
    totalCorrect: 0,
    perfectRounds: 0,
    dailyCompleted: 0,
    dailyStreak: 0,
    lastDailyDate: "",
    modeCorrect: {},
    modeAnswered: {},
    unlocked: [],
    leaderboard: []
  });

  function normalizeState(saved) {
    if (!saved || typeof saved !== "object" || Array.isArray(saved)) return defaultState();
    const parsed = Object.assign(defaultState(), saved);
    const defaults = defaultState();
    const numericKeys = ["xp", "streak", "bestStreak", "totalAnswered", "totalCorrect", "perfectRounds", "dailyCompleted", "dailyStreak"];
    numericKeys.forEach(key => {
      parsed[key] = Number.isInteger(parsed[key]) && parsed[key] >= 0 ? parsed[key] : defaults[key];
    });
    parsed.sound = typeof parsed.sound === "boolean" ? parsed.sound : defaults.sound;
    parsed.lastDailyDate = typeof parsed.lastDailyDate === "string" ? parsed.lastDailyDate : "";
    parsed.modeCorrect = parsed.modeCorrect && typeof parsed.modeCorrect === "object" && !Array.isArray(parsed.modeCorrect)
      ? parsed.modeCorrect
      : {};
    parsed.modeAnswered = parsed.modeAnswered && typeof parsed.modeAnswered === "object" && !Array.isArray(parsed.modeAnswered)
      ? parsed.modeAnswered
      : {};
    parsed.unlocked = Array.isArray(parsed.unlocked)
      ? parsed.unlocked.filter(id => typeof id === "string")
      : [];
    parsed.leaderboard = Array.isArray(parsed.leaderboard)
      ? parsed.leaderboard.filter(row => row && typeof row === "object")
      : [];
    if (parsed.theme === "dark") parsed.theme = "synthwave";
    if (parsed.theme === "light") parsed.theme = "paper";
    if (!THEMES.includes(parsed.theme)) parsed.theme = "synthwave";

    if (parsed.lastDailyDate) {
      const yesterday = new Date();
      yesterday.setDate(yesterday.getDate() - 1);
      const yesterdayKey = yesterday.getFullYear() + "-" + String(yesterday.getMonth() + 1).padStart(2, "0") + "-" + String(yesterday.getDate()).padStart(2, "0");
      if (parsed.lastDailyDate !== todayKey() && parsed.lastDailyDate !== yesterdayKey) {
        parsed.dailyStreak = 0;
      }
    } else {
      parsed.dailyStreak = 0;
    }
    return parsed;
  }

  function loadState() {
    try {
      const raw = localStorage.getItem(STORAGE_KEY);
      if (!raw) return defaultState();
      return normalizeState(JSON.parse(raw));
    } catch {
      return defaultState();
    }
  }

  function saveState() {
    try {
      localStorage.setItem(STORAGE_KEY, JSON.stringify(state));
    } catch {
      // Ignore storage errors in restricted contexts
    }
  }

  function exportProgress() {
    const backup = {
      format: "syntax42-progress",
      version: 1,
      exportedAt: new Date().toISOString(),
      state
    };
    const blob = new Blob([JSON.stringify(backup, null, 2)], { type: "application/json" });
    const url = URL.createObjectURL(blob);
    const link = document.createElement("a");
    link.href = url;
    link.download = "syntax42-progress-" + todayKey() + ".json";
    document.body.append(link);
    link.click();
    link.remove();
    setTimeout(() => URL.revokeObjectURL(url), 1000);
  }

  async function importProgress(file) {
    try {
      if (file.size > 1024 * 1024) throw new Error("Backup file is too large.");
      const backup = JSON.parse(await file.text());
      if (!backup || backup.format !== "syntax42-progress" || backup.version !== 1 ||
          !backup.state || typeof backup.state !== "object" || Array.isArray(backup.state)) {
        throw new Error("This is not a supported Syntax42 progress backup.");
      }
      if (!window.confirm("Import this backup and replace the progress saved in this browser?")) return;
      state = normalizeState(backup.state);
      saveState();
      window.location.reload();
    } catch (error) {
      window.alert(error.message || "Could not read the selected progress backup.");
    }
  }

  let state = loadState();
  const $ = id => document.getElementById(id);

  // Web Audio Synth SFX (zero external assets)
  let audioCtx = null;
  function playSfx(kind) {
    if (!state.sound) return;
    try {
      const Ctx = window.AudioContext || window.webkitAudioContext;
      if (!Ctx) return;
      if (!audioCtx) audioCtx = new Ctx();
      if (audioCtx.state === "suspended") audioCtx.resume();
      const now = audioCtx.currentTime;
      const notes = kind === "good"
        ? [[523.25, 0, 0.09], [659.25, 0.07, 0.11], [783.99, 0.14, 0.16]]
        : kind === "bad"
          ? [[240, 0, 0.12], [180, 0.1, 0.18]]
          : kind === "win"
            ? [[523.25, 0, 0.09], [659.25, 0.08, 0.09], [783.99, 0.16, 0.1], [1046.5, 0.24, 0.22]]
            : [[440, 0, 0.04]];
      notes.forEach(([freq, offset, dur]) => {
        const osc = audioCtx.createOscillator();
        const gain = audioCtx.createGain();
        osc.type = kind === "bad" ? "sawtooth" : "triangle";
        osc.frequency.setValueAtTime(freq, now + offset);
        gain.gain.setValueAtTime(0.06, now + offset);
        gain.gain.exponentialRampToValueAtTime(0.001, now + offset + dur);
        osc.connect(gain);
        gain.connect(audioCtx.destination);
        osc.start(now + offset);
        osc.stop(now + offset + dur + 0.02);
      });
    } catch {
      // Ignore audio errors
    }
  }

  // Confetti particle engine
  const particles = [];
  let fxAnimating = false;
  function burstConfetti(count, originX, originY) {
    if (window.matchMedia && window.matchMedia("(prefers-reduced-motion: reduce)").matches) return;
    const canvas = $("fx-canvas");
    if (!canvas || !canvas.getContext) return;
    canvas.width = window.innerWidth;
    canvas.height = window.innerHeight;
    const colors = ["#00f5d4", "#ffb703", "#ff4d6d", "#06d6a0", "#c77dff"];
    const cx = originX ?? canvas.width / 2;
    const cy = originY ?? canvas.height * 0.35;
    for (let i = 0; i < count; i++) {
      const angle = Math.random() * Math.PI * 2;
      const speed = 2.5 + Math.random() * 6.5;
      particles.push({
        x: cx,
        y: cy,
        vx: Math.cos(angle) * speed,
        vy: Math.sin(angle) * speed - 3.2,
        size: 4 + Math.random() * 5,
        color: colors[i % colors.length],
        life: 1,
        decay: 0.016 + Math.random() * 0.016
      });
    }
    if (!fxAnimating) {
      fxAnimating = true;
      const ctx = canvas.getContext("2d");
      const tick = () => {
        ctx.clearRect(0, 0, canvas.width, canvas.height);
        for (let i = particles.length - 1; i >= 0; i--) {
          const p = particles[i];
          p.x += p.vx;
          p.y += p.vy;
          p.vy += 0.18;
          p.life -= p.decay;
          if (p.life <= 0) {
            particles.splice(i, 1);
            continue;
          }
          ctx.globalAlpha = p.life;
          ctx.fillStyle = p.color;
          ctx.fillRect(p.x, p.y, p.size, p.size * 0.7);
        }
        ctx.globalAlpha = 1;
        if (particles.length) requestAnimationFrame(tick);
        else fxAnimating = false;
      };
      requestAnimationFrame(tick);
    }
  }

  function spawnXpFloater(el, text) {
    const floater = document.createElement("div");
    floater.className = "xp-floater";
    floater.textContent = text;
    const rect = el ? el.getBoundingClientRect() : { left: window.innerWidth / 2, top: 200, width: 0 };
    floater.style.left = rect.left + rect.width / 2 + "px";
    floater.style.top = rect.top + "px";
    document.body.appendChild(floater);
    setTimeout(() => floater.remove(), 1150);
  }

  function showToast(msg) {
    const stack = $("toast-stack");
    if (!stack) return;
    const toast = document.createElement("div");
    toast.className = "toast";
    toast.textContent = msg;
    stack.appendChild(toast);
    setTimeout(() => toast.remove(), 3400);
  }

  function popPill(id) {
    const el = $(id);
    if (!el) return;
    el.classList.remove("pop");
    void el.offsetWidth;
    el.classList.add("pop");
    setTimeout(() => el.classList.remove("pop"), 320);
  }

  function shuffle(arr, rng = Math.random) {
    const out = arr.slice();
    for (let i = out.length - 1; i > 0; i--) {
      const j = Math.floor(rng() * (i + 1));
      [out[i], out[j]] = [out[j], out[i]];
    }
    return out;
  }

  function seededRng(seedStr) {
    let h = 2166136261;
    for (let i = 0; i < seedStr.length; i++) {
      h ^= seedStr.charCodeAt(i);
      h = Math.imul(h, 16777619);
    }
    return () => {
      h += 0x6d2b79f5;
      let t = Math.imul(h ^ (h >>> 15), 1 | h);
      t ^= t + Math.imul(t ^ (t >>> 7), 61 | t);
      return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
    };
  }

  const KW_RE = /\b(?:fn|func|function|def|defn|defun|define|let|const|var|val|mut|if|else|elif|elsif|then|end|for|while|loop|do|return|match|switch|case|when|where|select|from|import|using|include|module|struct|class|enum|impl|trait|interface|type|public|private|static|void|int|float|double|bool|boolean|string|true|false|null|nil|None|print|println|puts|echo|SELECT|FROM|WHERE|HAVING|GROUP|BY|BEGIN|END|PROCEDURE|FUNCTION|RETURN)\b/;
  const TOKEN_RE = /(\/\/[^\n]*|#[^\n]*|--[^\n]*|\/\*[\s\S]*?\*\/|"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|\b\d+(?:\.\d+)?\b|\b[A-Za-z_][A-Za-z0-9_]*\b|[=<>!+\-*\/%&|^~?:]+)/g;

  function renderHighlighted(container, code) {
    container.textContent = "";
    let last = 0;
    const text = String(code || "");
    TOKEN_RE.lastIndex = 0;
    let m;
    while ((m = TOKEN_RE.exec(text)) !== null) {
      if (m.index > last) {
        container.appendChild(document.createTextNode(text.slice(last, m.index)));
      }
      const tok = m[0];
      let cls = "";
      if (tok.startsWith("//") || tok.startsWith("#") || tok.startsWith("--") || tok.startsWith("/*")) {
        cls = "tok-cmt";
      } else if (tok.startsWith('"') || tok.startsWith("'")) {
        cls = "tok-str";
      } else if (/^\d/.test(tok)) {
        cls = "tok-num";
      } else if (KW_RE.test(tok)) {
        cls = "tok-kw";
      } else if (/^[=<>!+\-*\/%&|^~?:]+$/.test(tok)) {
        cls = "tok-op";
      }
      if (cls) {
        const span = document.createElement("span");
        span.className = cls;
        span.textContent = tok;
        container.appendChild(span);
      } else {
        container.appendChild(document.createTextNode(tok));
      }
      last = m.index + tok.length;
    }
    if (last < text.length) {
      container.appendChild(document.createTextNode(text.slice(last)));
    }
  }

  function cardFilename(c) {
    if (!cardFilename.cache) cardFilename.cache = new Map();
    if (!cardFilename.cache.has(c)) cardFilename.cache.set(c, c[1].split("/").pop());
    return cardFilename.cache.get(c);
  }

  function cardTier(c) {
    if (!cardTier.cache) cardTier.cache = new Map();
    if (cardTier.cache.has(c)) return cardTier.cache.get(c);
    let tier;
    if (BEGINNER_NAMES.has(c[0])) tier = "beginner";
    else if ((c[4] || "").split("\n").length >= 18) tier = "intermediate";
    else tier = "expert";
    cardTier.cache.set(c, tier);
    return tier;
  }

  function previewSnippet(c, maxLines = 16) {
    const lines = String(c[4] || "").split("\n");
    if (lines.length <= maxLines) return c[4];
    return lines.slice(0, maxLines).join("\n") + "\n// ... (" + (lines.length - maxLines) + " more lines)";
  }

  function todayKey() {
    const d = new Date();
    return d.getFullYear() + "-" + String(d.getMonth() + 1).padStart(2, "0") + "-" + String(d.getDate()).padStart(2, "0");
  }

  function applyTheme() {
    const t = THEMES.includes(state.theme) ? state.theme : "synthwave";
    document.documentElement.setAttribute("data-theme", t);
    document.querySelectorAll("[data-theme-pick]").forEach(btn => {
      btn.classList.toggle("active", btn.dataset.themePick === t);
    });
    if ($("sound-toggle")) {
      $("sound-toggle").textContent = state.sound ? "SFX: On" : "SFX: Off";
    }
  }

  function updateHud() {
    const level = Math.floor(state.xp / 150) + 1;
    $("hud-xp").textContent = state.xp;
    $("hud-level").textContent = level;
    $("hud-streak").textContent = state.streak;
    $("hud-daily").textContent = state.dailyStreak;
    if ($("xp-meter-fill")) {
      $("xp-meter-fill").style.width = ((state.xp % 150) / 150) * 100 + "%";
    }
    if ($("combo-badge")) {
      $("combo-badge").hidden = state.streak < 2;
      $("combo-badge").textContent = state.streak + "x COMBO";
    }
    if ($("streak-pill")) {
      $("streak-pill").classList.toggle("pill-hot", state.streak >= 3);
    }
    ACHIEVEMENTS.forEach(a => {
      if (!state.unlocked.includes(a.id) && a.check(state)) {
        state.unlocked.push(a.id);
        showToast("Achievement Unlocked: " + a.name);
        burstConfetti(36);
      }
    });
    saveState();
  }

  function copyText(text, btn) {
    const orig = btn.textContent;
    const done = () => {
      btn.textContent = "Copied!";
      setTimeout(() => { btn.textContent = orig; }, 1200);
    };
    const failed = () => {
      btn.textContent = "Copy unavailable";
      setTimeout(() => { btn.textContent = orig; }, 1200);
    };
    if (navigator.clipboard && navigator.clipboard.writeText) {
      navigator.clipboard.writeText(text).then(done).catch(failed);
    } else {
      try {
        const textarea = document.createElement("textarea");
        textarea.value = text;
        textarea.setAttribute("readonly", "");
        textarea.style.position = "fixed";
        textarea.style.opacity = "0";
        document.body.appendChild(textarea);
        textarea.select();
        const copied = document.execCommand("copy");
        textarea.remove();
        if (copied) done();
        else failed();
      } catch {
        failed();
      }
    }
  }

  // Quiz Engine
  let roundQuestions = [];
  let roundResults = [];
  let roundScore = 0;
  let roundMode = "language";
  let roundDiff = "intermediate";
  let selectedMode = "language";
  let selectedDiff = "intermediate";
  let selectedTimer = 30;
  let isDailyRound = false;
  let locked = false;
  let timerId = null;
  let timeLeft = 0;
  let timeMax = 30;
  let timerPaused = false;
  let timerAutoPaused = false;
  let currentCodeRaw = "";
  let roundXpEarned = 0;
  let roundDailyBonus = 0;

  function stopTimer() {
    if (timerId) {
      clearInterval(timerId);
      timerId = null;
    }
  }

  function startTimer() {
    stopTimer();
    timerPaused = false;
    timerAutoPaused = false;
    if ($("timer-pause-btn")) {
      $("timer-pause-btn").hidden = false;
      $("timer-pause-btn").textContent = "Pause";
      $("timer-pause-btn").setAttribute("aria-pressed", "false");
      $("timer-pause-btn").setAttribute("aria-label", "Pause timer");
    }
    const limit = Number(selectedTimer);
    timeMax = limit;
    if (!limit) {
      $("timer-wrap").hidden = true;
      $("timer-label").textContent = "Untimed";
      if ($("timer-pause-btn")) $("timer-pause-btn").hidden = true;
      return;
    }
    $("timer-wrap").hidden = false;
    $("timer-wrap").classList.remove("urgent");
    timeLeft = limit;
    $("timer-label").textContent = timeLeft + "s";
    $("timer-bar").style.width = "100%";
    timerId = setInterval(() => {
      timeLeft -= 1;
      $("timer-label").textContent = Math.max(0, timeLeft) + "s";
      $("timer-bar").style.width = Math.max(0, (timeLeft / timeMax) * 100) + "%";
      if (timeLeft <= 5 && timeLeft > 0) {
        $("timer-wrap").classList.add("urgent");
      }
      if (timeLeft <= 0) {
        stopTimer();
        handleTimeout();
      }
    }, 1000);
  }

  function resumeTimer() {
    if (locked || timerPaused || timeMax <= 0 || timeLeft <= 0) return;
    stopTimer();
    $("timer-wrap").hidden = false;
    $("timer-label").textContent = timeLeft + "s";
    $("timer-bar").style.width = Math.max(0, (timeLeft / timeMax) * 100) + "%";
    timerId = setInterval(() => {
      timeLeft -= 1;
      $("timer-label").textContent = Math.max(0, timeLeft) + "s";
      $("timer-bar").style.width = Math.max(0, (timeLeft / timeMax) * 100) + "%";
      if (timeLeft <= 5 && timeLeft > 0) {
        $("timer-wrap").classList.add("urgent");
      }
      if (timeLeft <= 0) {
        stopTimer();
        handleTimeout();
      }
    }, 1000);
  }

  function toggleTimerPause() {
    if (!timeMax || locked) return;
    timerPaused = !timerPaused;
    if (timerPaused) {
      timerAutoPaused = false;
      stopTimer();
      $("timer-pause-btn").textContent = "Resume";
      $("timer-pause-btn").setAttribute("aria-pressed", "true");
      $("timer-pause-btn").setAttribute("aria-label", "Resume timer");
      $("timer-label").textContent = timeLeft + "s paused";
    } else {
      $("timer-pause-btn").textContent = "Pause";
      $("timer-pause-btn").setAttribute("aria-pressed", "false");
      $("timer-pause-btn").setAttribute("aria-label", "Pause timer");
      resumeTimer();
    }
  }

  function buildLanguageQuestion(card, pool, rng) {
    const others = shuffle(
      pool.filter(x => x[0] !== card[0] && cardFilename(x) !== cardFilename(card)),
      rng
    ).slice(0, 3);
    const options = shuffle([card[0], ...others.map(x => x[0])], rng);
    return {
      mode: "language",
      prompt: "What programming language is this?",
      filename: cardFilename(card),
      tag: cardTier(card) + (card[5] ? " · " + card[5] : ""),
      code: previewSnippet(card, 18),
      options,
      answer: card[0],
      explanation: card[0] + " (" + cardFilename(card) + ")"
    };
  }

  function buildBankQuestion(item, mode, prompt, rng) {
    const options = shuffle([item.answer, ...item.distractors], rng);
    return {
      mode,
      prompt,
      filename: item.lang + " Challenge",
      tag: item.title || item.lang,
      code: item.code,
      options,
      answer: item.answer,
      explanation: item.lang + ": " + item.answer
    };
  }

  function generateRound({ mode, diff, count = 10, rng = Math.random, daily = false }) {
    isDailyRound = daily;
    roundMode = mode;
    roundDiff = diff;
    roundResults = [];
    roundScore = 0;
    roundXpEarned = 0;
    roundDailyBonus = 0;

    let pool = cards.filter(c => {
      const t = cardTier(c);
      if (diff === "beginner") return t === "beginner";
      if (diff === "intermediate") return t !== "expert" || Math.random() > 0.4;
      return true;
    });
    if (pool.length < 10) pool = cards;

    const qs = [];
    if (mode === "language") {
      shuffle(pool, rng).slice(0, count).forEach(c => qs.push(buildLanguageQuestion(c, cards, rng)));
    } else if (mode === "output") {
      shuffle(OUTPUT_BANK, rng).slice(0, Math.min(count, OUTPUT_BANK.length))
        .forEach(item => qs.push(buildBankQuestion(item, "output", "What does this snippet output?", rng)));
    } else if (mode === "syntax") {
      shuffle(SYNTAX_BANK, rng).slice(0, Math.min(count, SYNTAX_BANK.length))
        .forEach(item => qs.push(buildBankQuestion(item, "syntax", item.prompt, rng)));
    } else if (mode === "error") {
      shuffle(ERROR_BANK, rng).slice(0, Math.min(count, ERROR_BANK.length))
        .forEach(item => qs.push(buildBankQuestion(item, "error", "Identify the bug in this " + item.lang + " snippet:", rng)));
    } else if (mode === "mixed") {
      const langs = shuffle(pool, rng).slice(0, 2).map(c => buildLanguageQuestion(c, cards, rng));
      const out = buildBankQuestion(shuffle(OUTPUT_BANK, rng)[0], "output", "What does this snippet output?", rng);
      const syn = buildBankQuestion(shuffle(SYNTAX_BANK, rng)[0], "syntax", "Select the valid syntax:", rng);
      const err = buildBankQuestion(shuffle(ERROR_BANK, rng)[0], "error", "Identify the bug:", rng);
      qs.push(...langs, out, syn, err);
    }

    roundQuestions = qs;
    $("round-stage").hidden = false;
    $("round-summary").hidden = true;
    renderQuestion();
  }

  function renderQuestion() {
    locked = false;
    const idx = roundResults.length;
    const q = roundQuestions[idx];
    if (!q) {
      stopTimer();
      $("feedback-msg").textContent = "No questions are available. Please choose a valid mode and try again.";
      $("feedback-msg").className = "feedback-msg bad";
      $("next-btn").hidden = true;
      return;
    }
    $("round-label").textContent = (isDailyRound ? "DAILY " : "") + "QUESTION " + (idx + 1) + " / " + roundQuestions.length;
    $("score-label").textContent = roundScore + " / " + roundQuestions.length;
    $("question-prompt").textContent = q.prompt;
    $("code-filename").textContent = q.filename;
    $("question-tag").textContent = q.tag;
    currentCodeRaw = q.code;
    renderHighlighted($("code-display"), q.code);
    $("feedback-msg").textContent = "";
    $("feedback-msg").className = "feedback-msg";
    $("next-btn").hidden = true;

    $("progress-track").replaceChildren(...roundQuestions.map((_, i) => {
      const d = document.createElement("div");
      d.className = "track-dot";
      if (i < idx) d.classList.add(roundResults[i] ? "good" : "bad");
      else if (i === idx) d.classList.add("active");
      return d;
    }));

    $("choices-grid").setAttribute("role", "group");
    $("choices-grid").setAttribute("aria-label", "Answer choices");
    $("choices-grid").replaceChildren(...q.options.map((opt, i) => {
      const btn = document.createElement("button");
      btn.type = "button";
      btn.className = "choice-btn";
      btn.setAttribute("aria-label", "Answer " + (i + 1) + ": " + opt);
      btn.setAttribute("aria-describedby", "question-prompt");
      const kbd = document.createElement("span");
      kbd.className = "choice-key";
      kbd.textContent = String(i + 1);
      const span = document.createElement("span");
      span.className = "choice-text";
      span.textContent = opt;
      btn.append(kbd, span);
      btn.onclick = () => submitAnswer(opt, btn);
      return btn;
    }));

    startTimer();
  }

  function submitAnswer(selected, clickedBtn) {
    if (locked) return;
    locked = true;
    stopTimer();
    const idx = roundResults.length;
    const q = roundQuestions[idx];
    const ok = selected === q.answer;
    roundResults.push(ok);
    state.totalAnswered += 1;
    state.modeAnswered[q.mode] = (state.modeAnswered[q.mode] || 0) + 1;

    let gainedXp = 0;
    if (ok) {
      roundScore += 1;
      state.totalCorrect += 1;
      state.streak += 1;
      state.bestStreak = Math.max(state.bestStreak, state.streak);
      state.modeCorrect[q.mode] = (state.modeCorrect[q.mode] || 0) + 1;
      const diffMult = roundDiff === "expert" ? 20 : roundDiff === "intermediate" ? 15 : 10;
      const timeBonus = timeMax > 0 ? Math.round((timeLeft / timeMax) * 10) : 0;
      gainedXp = diffMult + timeBonus + Math.min(state.streak * 2, 20);
      state.xp += gainedXp;
      roundXpEarned += gainedXp;
      playSfx("good");
      popPill("xp-pill");
      popPill("streak-pill");
      const rect = clickedBtn ? clickedBtn.getBoundingClientRect() : null;
      burstConfetti(22, rect ? rect.left + rect.width / 2 : undefined, rect ? rect.top + 16 : undefined);
      spawnXpFloater(clickedBtn, "+" + gainedXp + " XP" + (state.streak >= 3 ? " · " + state.streak + "x" : ""));
    } else {
      state.streak = 0;
      playSfx("bad");
    }

    [...$("choices-grid").children].forEach((btn, i) => {
      btn.disabled = true;
      if (q.options[i] === q.answer) btn.classList.add("good");
      else if (btn === clickedBtn) btn.classList.add("bad");
    });

    $("progress-track").children[idx].className = "track-dot " + (ok ? "good" : "bad");
    $("score-label").textContent = roundScore + " / " + roundQuestions.length;
    $("feedback-msg").textContent = (ok ? "Correct! " : "Answer: ") + q.explanation;
    $("feedback-msg").className = "feedback-msg " + (ok ? "good" : "bad");
    $("next-btn").textContent = idx + 1 >= roundQuestions.length ? "Finish Round →" : "Next Question →";
    $("next-btn").hidden = false;
    updateHud();
  }

  function handleTimeout() {
    if (locked) return;
    submitAnswer("__TIMEOUT__", null);
    $("feedback-msg").textContent = "Time's up! Answer: " + roundQuestions[roundResults.length - 1].explanation;
  }

  function finishRound() {
    stopTimer();
    $("round-stage").hidden = true;
    $("round-summary").hidden = false;
    const total = roundQuestions.length;
    $("summary-heading").textContent = roundScore + " / " + total + " Correct";
    $("summary-stats").textContent = "Accuracy: " + Math.round((roundScore / total) * 100) + "% · Best streak: " + state.bestStreak + " · Total XP: " + state.xp;

    if (roundScore === total && total >= 10) {
      state.perfectRounds += 1;
    }
    if (roundScore >= Math.ceil(total * 0.7)) {
      playSfx("win");
      burstConfetti(70);
    }
    if (isDailyRound && state.lastDailyDate !== todayKey()) {
      state.dailyCompleted += 1;
      state.dailyStreak += 1;
      state.lastDailyDate = todayKey();
      state.xp += 50;
      roundDailyBonus = 50;
    }
    state.leaderboard.push({
      mode: isDailyRound ? "daily" : roundMode,
      diff: roundDiff,
      score: roundScore + "/" + total,
      pct: Math.round((roundScore / total) * 100),
      xp: roundXpEarned + roundDailyBonus,
      date: todayKey()
    });
    state.leaderboard.sort((a, b) => b.pct - a.pct || b.xp - a.xp);
    state.leaderboard = state.leaderboard.slice(0, 10);
    updateHud();
    renderStats();
    renderDaily();

    const missed = roundQuestions.filter((_, i) => !roundResults[i]);
    $("summary-review").replaceChildren(...missed.map(q => {
      const box = document.createElement("div");
      box.className = "stat-card";
      const h = document.createElement("h4");
      h.textContent = q.filename + " — " + q.explanation;
      const pre = document.createElement("pre");
      pre.className = "code-pre";
      renderHighlighted(pre, q.code);
      box.append(h, pre);
      return box;
    }));
  }

  // Daily Challenge
  function renderDaily() {
    const today = todayKey();
    $("daily-date-label").textContent = "Challenge seed for " + today;
    const doneToday = state.lastDailyDate === today;
    $("daily-status-box").textContent = doneToday
      ? "Today's Daily Challenge (" + today + ") is complete! Daily streak: " + state.dailyStreak + " day(s). You can still replay it for practice."
      : "5 mixed questions (Language, Output, Syntax, Error) seeded uniquely for " + today + ". Complete to earn +50 bonus XP and grow your Daily Streak.";
  }

  // Random Discovery
  let currentDiscover = null;
  function showRandomLanguage() {
    if (!cards.length) return;
    currentDiscover = cards[Math.floor(Math.random() * cards.length)];
    $("discover-meta").textContent = currentDiscover[0] + " · Extensions: " + (currentDiscover[3].join(", ") || "filename-based") + " · Tier: " + cardTier(currentDiscover);
    $("discover-file").textContent = currentDiscover[1];
    $("discover-group").textContent = currentDiscover[5] ? "Group: " + currentDiscover[5] : "Standalone";
    renderHighlighted($("discover-code"), currentDiscover[4]);
  }

  // Language Explorer
  function renderExplorer() {
    const q = $("explorer-search").value.trim().toLowerCase();
    const tier = $("explorer-tier").value;
    const matches = cards.filter(c => {
      if (tier !== "all" && cardTier(c) !== tier) return false;
      if (!q) return true;
      return [c[0], c[1], c[5] || "", ...(c[3] || [])].some(x => x.toLowerCase().includes(q));
    });
    $("explorer-count").textContent = matches.length + " languages";
    const slice = matches.slice(0, 80);
    $("explorer-list").replaceChildren(...slice.map(c => {
      const det = document.createElement("details");
      det.className = "lang-item";
      const sum = document.createElement("summary");
      sum.className = "lang-summary";
      const left = document.createElement("span");
      left.className = "lang-name";
      const dot = document.createElement("span");
      dot.className = "swatch";
      dot.style.background = c[2] || "#00f5d4";
      left.append(dot, document.createTextNode(c[0]));

      const right = document.createElement("span");
      right.className = "control-group";
      const extTag = document.createElement("span");
      extTag.className = "tag";
      extTag.textContent = cardFilename(c) + " · " + (c[4] || "").length + " B";
      right.appendChild(extTag);
      sum.append(left, right);

      const wrap = document.createElement("div");
      det.addEventListener("toggle", () => {
        if (det.open && !wrap.hasChildNodes()) {
          const pre = document.createElement("pre");
          pre.className = "code-pre";
          renderHighlighted(pre, c[4]);
          const bar = document.createElement("div");
          bar.className = "code-header";
          const pathSpan = document.createElement("span");
          pathSpan.textContent = c[1] + (c[5] ? " · Parent: " + c[5] : "");
          const copyBtn = document.createElement("button");
          copyBtn.type = "button";
          copyBtn.className = "btn btn-sm";
          copyBtn.textContent = "Copy";
          copyBtn.onclick = () => copyText(c[4], copyBtn);
          bar.append(pathSpan, copyBtn);
          wrap.append(bar, pre);
        }
      });
      det.append(sum, wrap);
      return det;
    }));
  }

  // Compare Two Languages
  function initCompare() {
    if (!cards.length) return;
    const opts = cards.map((c, idx) => {
      const o = document.createElement("option");
      o.value = String(idx);
      o.textContent = c[0] + " (" + cardFilename(c) + ")";
      return o;
    });
    $("compare-a").replaceChildren(...opts.map(o => o.cloneNode(true)));
    $("compare-b").replaceChildren(...opts.map(o => o.cloneNode(true)));
    const pyIdx = Math.max(0, cards.findIndex(c => c[0] === "Python"));
    const rsIdx = Math.max(1, cards.findIndex(c => c[0] === "Rust"));
    $("compare-a").value = String(pyIdx);
    $("compare-b").value = String(rsIdx);
    renderCompare();
  }

  function renderCompare() {
    const a = cards[Number($("compare-a").value)];
    const b = cards[Number($("compare-b").value)];
    if (!a || !b) return;
    $("compare-grid").replaceChildren(...[a, b].map(c => {
      const card = document.createElement("div");
      card.className = "code-card";
      const head = document.createElement("div");
      head.className = "code-header";
      const title = document.createElement("span");
      title.textContent = c[0] + " · " + cardFilename(c) + " (" + (c[4] || "").length + " B)";
      const btn = document.createElement("button");
      btn.type = "button";
      btn.className = "btn btn-sm";
      btn.textContent = "Copy";
      btn.onclick = () => copyText(c[4], btn);
      head.append(title, btn);
      const pre = document.createElement("pre");
      pre.className = "code-pre";
      renderHighlighted(pre, c[4]);
      card.append(head, pre);
      return card;
    }));
  }

  // Stats & Leaderboard
  function renderStats() {
    const acc = state.totalAnswered ? Math.round((state.totalCorrect / state.totalAnswered) * 100) : 0;
    const modeNames = { language: "Language", output: "Output", syntax: "Syntax", error: "Error", mixed: "Daily" };
    const modeAccuracies = Object.keys(modeNames).map(mode => {
      const answered = state.modeAnswered[mode] || 0;
      const correct = state.modeCorrect[mode] || 0;
      return answered ? modeNames[mode] + " " + Math.round((correct / answered) * 100) + "%" : null;
    }).filter(Boolean);
    const items = [
      ["Total XP", state.xp],
      ["Current / Best Streak", state.streak + " / " + state.bestStreak],
      ["Overall Accuracy", acc + "% (" + state.totalCorrect + "/" + state.totalAnswered + ")"],
      ["Mode Accuracy", modeAccuracies.join(" · ") || "No mode data yet"]
    ];
    $("stats-cards").replaceChildren(...items.map(([label, val]) => {
      const d = document.createElement("div");
      d.className = "stat-card";
      const h = document.createElement("h4");
      h.textContent = label;
      const v = document.createElement("div");
      v.className = "stat-val";
      v.textContent = String(val);
      d.append(h, v);
      return d;
    }));

    $("achievements-grid").replaceChildren(...ACHIEVEMENTS.map(a => {
      const unlocked = state.unlocked.includes(a.id);
      const d = document.createElement("div");
      d.className = "badge-card" + (unlocked ? " unlocked" : "");
      const title = document.createElement("strong");
      title.textContent = (unlocked ? "★ " : "☆ ") + a.name;
      const p = document.createElement("div");
      p.className = "brand-sub";
      p.textContent = a.desc;
      d.append(title, p);
      return d;
    }));

    $("leaderboard-body").replaceChildren(...(state.leaderboard.length
      ? state.leaderboard.map((row, idx) => {
        const tr = document.createElement("tr");
        [idx + 1, row.mode, row.diff, row.score + " (" + row.pct + "%)", "+" + row.xp, row.date].forEach(val => {
          const td = document.createElement("td");
          td.textContent = String(val);
          tr.appendChild(td);
        });
        return tr;
      })
      : [(() => {
        const tr = document.createElement("tr");
        const td = document.createElement("td");
        td.colSpan = 6;
        td.textContent = "Complete a round to record your first local leaderboard entry.";
        tr.appendChild(td);
        return tr;
      })()]));
  }

  function switchView(name) {
    stopTimer();
    document.querySelectorAll(".tab-btn").forEach(b => b.classList.toggle("active", b.dataset.view === name));
    document.querySelectorAll(".tab-btn").forEach(b => b.setAttribute("aria-selected", b.dataset.view === name ? "true" : "false"));
    ["play", "daily", "discover", "explorer", "compare", "stats"].forEach(v => {
      $("view-" + v).hidden = v !== name;
    });
    if (name === "play" && !$("round-stage").hidden) resumeTimer();
    if (name === "discover" && !currentDiscover) showRandomLanguage();
    if (name === "explorer") renderExplorer();
    if (name === "stats") renderStats();
    if (name === "daily") renderDaily();
  }

  // Event bindings
  document.querySelectorAll(".tab-btn").forEach(btn => {
    btn.setAttribute("role", "tab");
    btn.setAttribute("aria-selected", btn.classList.contains("active") ? "true" : "false");
    btn.onclick = () => switchView(btn.dataset.view);
  });
  document.querySelectorAll("[data-theme-pick]").forEach(btn => {
    btn.setAttribute("aria-pressed", btn.dataset.themePick === state.theme ? "true" : "false");
    btn.onclick = () => {
      state.theme = btn.dataset.themePick;
      document.querySelectorAll("[data-theme-pick]").forEach(themeBtn => {
        themeBtn.setAttribute("aria-pressed", themeBtn.dataset.themePick === state.theme ? "true" : "false");
      });
      applyTheme();
      playSfx("click");
      saveState();
    };
  });
  document.querySelectorAll("[data-mode]").forEach(btn => {
    btn.setAttribute("aria-pressed", btn.classList.contains("active") ? "true" : "false");
    btn.onclick = () => {
      selectedMode = btn.dataset.mode;
      document.querySelectorAll("[data-mode]").forEach(b => {
        b.classList.toggle("active", b === btn);
        b.setAttribute("aria-pressed", b === btn ? "true" : "false");
      });
      playSfx("click");
      generateRound({ mode: selectedMode, diff: selectedDiff });
    };
  });
  document.querySelectorAll("[data-diff]").forEach(btn => {
    btn.setAttribute("aria-pressed", btn.classList.contains("tier-active") ? "true" : "false");
    btn.onclick = () => {
      selectedDiff = btn.dataset.diff;
      document.querySelectorAll("[data-diff]").forEach(b => {
        b.classList.toggle("tier-active", b === btn);
        b.setAttribute("aria-pressed", b === btn ? "true" : "false");
      });
      playSfx("click");
      generateRound({ mode: selectedMode, diff: selectedDiff });
    };
  });
  document.querySelectorAll("[data-timer]").forEach(btn => {
    btn.setAttribute("aria-pressed", btn.classList.contains("active") ? "true" : "false");
    btn.onclick = () => {
      selectedTimer = Number(btn.dataset.timer);
      document.querySelectorAll("[data-timer]").forEach(b => {
        b.classList.toggle("active", b === btn);
        b.setAttribute("aria-pressed", b === btn ? "true" : "false");
      });
      playSfx("click");
      if (!$("view-play").hidden && !$("round-stage").hidden && !locked) startTimer();
    };
  });
  if ($("sound-toggle")) {
    $("sound-toggle").onclick = () => {
      state.sound = !state.sound;
      applyTheme();
      if (state.sound) playSfx("click");
      saveState();
    };
  }
  $("new-round-btn").onclick = () => generateRound({
    mode: selectedMode,
    diff: selectedDiff
  });
  $("play-again-btn").onclick = () => generateRound({
    mode: roundMode,
    diff: roundDiff,
    daily: isDailyRound,
    count: isDailyRound ? 5 : 10,
    rng: isDailyRound ? seededRng(todayKey()) : Math.random
  });
  $("next-btn").onclick = () => {
    if (roundResults.length >= roundQuestions.length) finishRound();
    else renderQuestion();
  };
  $("start-daily-btn").onclick = () => {
    switchView("play");
    generateRound({ mode: "mixed", diff: "intermediate", count: 5, rng: seededRng(todayKey()), daily: true });
  };
  $("copy-play-btn").onclick = () => copyText(currentCodeRaw, $("copy-play-btn"));
  $("timer-pause-btn").onclick = toggleTimerPause;
  $("random-lang-btn").onclick = showRandomLanguage;
  $("copy-discover-btn").onclick = () => currentDiscover && copyText(currentDiscover[4], $("copy-discover-btn"));
  $("explorer-search").oninput = renderExplorer;
  $("explorer-tier").onchange = renderExplorer;
  $("compare-a").onchange = renderCompare;
  $("compare-b").onchange = renderCompare;
  $("swap-compare-btn").onclick = () => {
    const tmp = $("compare-a").value;
    $("compare-a").value = $("compare-b").value;
    $("compare-b").value = tmp;
    renderCompare();
  };
  $("reset-progress-btn").onclick = () => {
    if (!window.confirm("Reset all Syntax42 XP, streaks, achievements, and leaderboard entries?")) return;
    state = defaultState();
    applyTheme();
    updateHud();
    renderStats();
    renderDaily();
  };
  $("export-progress-btn").onclick = exportProgress;
  $("import-progress-btn").onclick = () => $("import-progress-file").click();
  $("import-progress-file").onchange = async event => {
    const [file] = event.target.files || [];
    if (file) await importProgress(file);
    event.target.value = "";
  };

  document.addEventListener("visibilitychange", () => {
    if (document.hidden) {
      if (timeMax && !locked && !timerPaused) {
        timerPaused = true;
        timerAutoPaused = true;
        stopTimer();
        if ($("timer-pause-btn")) {
          $("timer-pause-btn").textContent = "Resume";
          $("timer-pause-btn").setAttribute("aria-pressed", "true");
          $("timer-pause-btn").setAttribute("aria-label", "Resume timer");
        }
        $("timer-label").textContent = timeLeft + "s paused";
      }
    } else if (!$("view-play").hidden && !$("round-stage").hidden) {
      if (timerAutoPaused) {
        timerPaused = false;
        timerAutoPaused = false;
        if ($("timer-pause-btn")) {
          $("timer-pause-btn").textContent = "Pause";
          $("timer-pause-btn").setAttribute("aria-pressed", "false");
          $("timer-pause-btn").setAttribute("aria-label", "Pause timer");
        }
      }
      resumeTimer();
    }
  });

  document.addEventListener("keydown", e => {
    if (e.ctrlKey || e.metaKey || e.altKey) return;
    const tag = (e.target && e.target.tagName) || "";
    const inInput = tag === "INPUT" || tag === "TEXTAREA" || tag === "SELECT";
    if (e.key === "/" && !inInput) {
      e.preventDefault();
      switchView("explorer");
      $("explorer-search").focus();
      return;
    }
    if (inInput) return;
    if (e.key.toLowerCase() === "t") {
      const nextIdx = (THEMES.indexOf(state.theme) + 1) % THEMES.length;
      state.theme = THEMES[nextIdx];
      applyTheme();
      playSfx("click");
      saveState();
    } else if (e.key.toLowerCase() === "r") {
      switchView("discover");
      showRandomLanguage();
    } else if (e.key.toLowerCase() === "p") {
      toggleTimerPause();
    } else if (!$("view-play").hidden && !$("round-stage").hidden) {
      if (!locked && /^[1-4]$/.test(e.key)) {
        const btn = $("choices-grid").children[Number(e.key) - 1];
        if (btn) btn.click();
      } else if (!locked && ["ArrowLeft", "ArrowRight", "ArrowUp", "ArrowDown"].includes(e.key)) {
        e.preventDefault();
        const choices = [...$("choices-grid").children];
        if (!choices.length) return;
        const current = choices.indexOf(document.activeElement);
        const forward = e.key === "ArrowRight" || e.key === "ArrowDown";
        const next = current < 0
          ? 0
          : (current + (forward ? 1 : -1) + choices.length) % choices.length;
        choices[next].focus();
      } else if (locked && e.key === "Enter") {
        e.preventDefault();
        $("next-btn").click();
      }
    }
  });

  // Boot
  applyTheme();
  updateHud();
  $("deck-subtitle").textContent = cards.length + " official Linguist programming languages";
  $("footer-count").textContent = cards.length + " programming languages · Offline ready";
  initCompare();
  renderDaily();
  if (cards.length) {
    generateRound({ mode: "language", diff: "intermediate" });
  } else {
    $("round-stage").hidden = true;
    $("summary-heading").textContent = "Language data unavailable";
    $("round-summary").hidden = false;
    $("summary-stats").textContent = "No language cards could be loaded. Rebuild the offline data and reload the page.";
  }
})();
