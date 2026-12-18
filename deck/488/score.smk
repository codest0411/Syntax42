rule score:
    output: "score.txt"
    shell: "echo 42 > {output}"
