#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
