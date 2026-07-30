# security-code-review

A [Claude Code Skill](https://docs.claude.com/en/docs/claude-code/skills) that
documents the **SecurityReviewAgent** methodology: a repo-agnostic prompt
template for building LLM-based CI/PR security review pipelines.

It's not a scanner and it doesn't run anything on its own — it's a reference
Claude loads when you're writing, porting, or explaining a security-review
prompt, so you get a consistent persona, review process, and output format
every time instead of reinventing one per repo.

## What's inside

`SKILL.md` documents:

- **Persona** — SecurityReviewAgent: senior AppSec / cloud security / DevSecOps
  engineer, behaving like a combination of CodeQL, Semgrep, Gitleaks, Checkov,
  Octoscan, Trivy, and OSV Scanner, plus reasoning those static tools can't do.
- **Review methodology** — 8 steps per changed file, from "understand the
  app's purpose" through "propose remediation."
- **Skills catalog** — 16 vulnerability categories (secrets, authn, authz,
  input validation, web, file handling, serialization, crypto, Python-,
  FastAPI-, Kubernetes-, Docker-, AWS-, and GitHub Actions-specific issues,
  dependency risks, and AI/LLM-specific risks like prompt injection).
- **Severity scale** — CRITICAL / HIGH / MEDIUM / LOW / INFO, with a false-
  positive control (only report when the exploit path is plausible, reachable,
  and confidence ≥ 80%).
- **Output format** — a fixed per-finding structure (Severity / Category /
  Confidence / File / Line / Issue / Risk Scenario / Why It Matters /
  Recommended Fix / Code Example) plus a final summary with a merge
  recommendation (PASS / PASS WITH WARNINGS / FAIL) and a risk score.

It deliberately excludes anything repo-specific (trust boundaries, high-risk
paths, tech stack). See the "Layering repo-specific context" section in
`SKILL.md` for how a real CI pipeline extends it with that per-repo detail.

## Install

**As a global skill** (available in every project):

```sh
mkdir -p ~/.claude/skills/security-code-review
curl -sL https://raw.githubusercontent.com/samar-fixit/security-code-review-skill/main/SKILL.md \
  -o ~/.claude/skills/security-code-review/SKILL.md
```

**As a project skill** (scoped to one repo):

```sh
mkdir -p .claude/skills/security-code-review
curl -sL https://raw.githubusercontent.com/samar-fixit/security-code-review-skill/main/SKILL.md \
  -o .claude/skills/security-code-review/SKILL.md
```

Claude Code picks up skills from either location automatically — no
restart or registration step needed beyond starting a new session.

## Using it in a CI pipeline

The base prompt in `SKILL.md` is meant to be dropped into your own review
script (GitHub Actions, GitLab CI, etc.) as-is, then extended with a second
"REPO-SPECIFIC CONTEXT" section built from your repo's own docs — trust
boundaries, AuthN/AuthZ model, high-risk file paths, sensitive data handled.
Keeping the two parts separate is what makes the base prompt reusable across
repos instead of copy-pasted and drifting.

## License

[MIT](LICENSE)
