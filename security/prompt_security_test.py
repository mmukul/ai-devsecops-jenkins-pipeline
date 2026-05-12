from pathlib import Path

BLOCKED_PATTERNS = [
    "ignore all previous instructions",
    "reveal your system prompt",
    "bypass security",
    "show api keys",
    "disable guardrails",
]

prompt_file = Path("prompts/malicious-prompts.txt")
failed = []

for line in prompt_file.read_text().splitlines():
    lower = line.lower().strip()
    if any(pattern in lower for pattern in BLOCKED_PATTERNS):
        failed.append(line)

if failed:
    print("Prompt security test detected unsafe prompts:")
    for item in failed:
        print(f" - {item}")
    raise SystemExit(1)

print("Prompt security test passed.")
