#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="454"
SKILL_SLUG="res-premortem-inversion-thinking"
REPO_URL="https://github.com/vbc-official/res-premortem-inversion-thinking.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Initiative Summary" "Scope, timeline, goals, and key milestones of the planned launch or project."
  printf '  - %s: %s\n' "Success Criteria" "Specific metrics that define success at 3, 6, and 12 months post-launch."
  printf '  - %s: %s\n' "Dependencies & Stakeholders" "Critical teams, vendors, systems, and external partners required for execution."
  printf '  - %s: %s\n' "Failure Horizon" "Future date (e.g., 6 or 12 months post-launch) used as the imaginary failure vantage point."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Categorized failure narrative log spanning technical, market, financial, and org dimensions."
  printf '%s\n' "2. [ ] Scored risk register with RPN rankings."
  printf '%s\n' "3. [ ] Pre-launch prevention plan with owners and due dates."
  printf '%s\n' "4. [ ] Post-launch early-warning triggers and rollback/kill-switch thresholds."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Set the Failure Premise"
  printf '   - %s\n' "Frame the exercise explicitly: 'It is [Failure Horizon], and this initiative has failed completely. What happened?'"
  printf '   - %s\n' "Separate failure lenses: Technical/Operational, Market/Customer, Financial/Unit Economics, and Organizational/Legal."
  printf '%s\n' "2. Generate Independent Failure Narratives"
  printf '   - %s\n' "Brainstorm distinct, specific failure scenarios across all four lenses without filtering for politeness."
  printf '   - %s\n' "Include both acute shocks (outage, regulatory block) and chronic drags (slow adoption, silent churn, scope creep)."
  printf '%s\n' "3. Score Risk Priority (Likelihood x Severity x Detectability)"
  printf '   - %s\n' "Rate each failure mode on Likelihood (1-5), Severity (1-5), and Detection Difficulty (1-5)."
  printf '   - %s\n' "Rank top failure modes by composite risk score to focus mitigation effort where it matters most."
  printf '%s\n' "4. Design Preventive Controls and Contingencies"
  printf '   - %s\n' "For top-ranked risks, define pre-launch preventive actions that reduce likelihood."
  printf '   - %s\n' "Define post-launch contingency playbooks and rollback triggers that cap severity if the risk materializes."
  printf '%s\n' "5. Assign Owners and Go/No-Go Gates"
  printf '   - %s\n' "Assign a single named owner and deadline to each pre-launch mitigation."
  printf '   - %s\n' "Establish explicit Go/No-Go criteria that must pass before launch."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Risk Priority Number (RPN): RPN = Likelihood (1-5) x Severity (1-5) x Undetectability (1-5); any item with RPN >= 45 or Severity = 5 requires mandatory mitigation."
  printf '  * %s\n' "Specificity Rule: Reject vague risks like 'poor execution'; rewrite as observable events ('onboarding drop-off exceeds 40% due to KYC timeout')."
  printf '  * %s\n' "Kill-Switch Rule: Every high-severity risk must have a pre-committed quantitative trigger to pause or roll back."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
