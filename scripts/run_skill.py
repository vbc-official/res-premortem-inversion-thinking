#!/usr/bin/env python3
"""Python runner and input validator for res-premortem-inversion-thinking."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "454",
  "slug": "res-premortem-inversion-thinking",
  "title": "Running Pre-Mortem Analyses to Surface Failure Modes Before Launch",
  "description": "Applies prospective hindsight and inversion thinking to surface hidden failure modes, execution bottlenecks, and unstated assumptions before a project launches.",
  "category": "Research, Learning & Critical Thinking",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Initiative Summary",
      "detail": "Scope, timeline, goals, and key milestones of the planned launch or project."
    },
    {
      "field": "Success Criteria",
      "detail": "Specific metrics that define success at 3, 6, and 12 months post-launch."
    },
    {
      "field": "Dependencies & Stakeholders",
      "detail": "Critical teams, vendors, systems, and external partners required for execution."
    },
    {
      "field": "Failure Horizon",
      "detail": "Future date (e.g., 6 or 12 months post-launch) used as the imaginary failure vantage point."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Set the Failure Premise",
      "actions": [
        "Frame the exercise explicitly: 'It is [Failure Horizon], and this initiative has failed completely. What happened?'",
        "Separate failure lenses: Technical/Operational, Market/Customer, Financial/Unit Economics, and Organizational/Legal."
      ]
    },
    {
      "stepTitle": "Generate Independent Failure Narratives",
      "actions": [
        "Brainstorm distinct, specific failure scenarios across all four lenses without filtering for politeness.",
        "Include both acute shocks (outage, regulatory block) and chronic drags (slow adoption, silent churn, scope creep)."
      ]
    },
    {
      "stepTitle": "Score Risk Priority (Likelihood x Severity x Detectability)",
      "actions": [
        "Rate each failure mode on Likelihood (1-5), Severity (1-5), and Detection Difficulty (1-5).",
        "Rank top failure modes by composite risk score to focus mitigation effort where it matters most."
      ]
    },
    {
      "stepTitle": "Design Preventive Controls and Contingencies",
      "actions": [
        "For top-ranked risks, define pre-launch preventive actions that reduce likelihood.",
        "Define post-launch contingency playbooks and rollback triggers that cap severity if the risk materializes."
      ]
    },
    {
      "stepTitle": "Assign Owners and Go/No-Go Gates",
      "actions": [
        "Assign a single named owner and deadline to each pre-launch mitigation.",
        "Establish explicit Go/No-Go criteria that must pass before launch."
      ]
    }
  ],
  "rules": [
    "Risk Priority Number (RPN): RPN = Likelihood (1-5) x Severity (1-5) x Undetectability (1-5); any item with RPN >= 45 or Severity = 5 requires mandatory mitigation.",
    "Specificity Rule: Reject vague risks like 'poor execution'; rewrite as observable events ('onboarding drop-off exceeds 40% due to KYC timeout').",
    "Kill-Switch Rule: Every high-severity risk must have a pre-committed quantitative trigger to pause or roll back."
  ],
  "pitfalls": [
    "Turning the premortem into a performative rubber-stamp exercise with mild, easily solved risks.",
    "Listing dozens of risks without prioritizing them or assigning pre-launch owners.",
    "Ignoring organizational or political failure modes (e.g., unclear ownership, sales misalignment) in favor of purely technical ones."
  ],
  "checklist": [
    "Categorized failure narrative log spanning technical, market, financial, and org dimensions.",
    "Scored risk register with RPN rankings.",
    "Pre-launch prevention plan with owners and due dates.",
    "Post-launch early-warning triggers and rollback/kill-switch thresholds."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
