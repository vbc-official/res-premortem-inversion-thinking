# Running Pre-Mortem Analyses to Surface Failure Modes Before Launch (Phân tích Pre-Mortem tìm điểm gãy trước khi ra mắt dự án)

> **Category / Danh mục:** Research, Learning & Critical Thinking | **Repository:** `vbc-official/res-premortem-inversion-thinking` | **License:** MIT

- **EN:** Applies prospective hindsight and inversion thinking to surface hidden failure modes, execution bottlenecks, and unstated assumptions before a project launches.
- **VI:** **Phân tích Pre-Mortem tìm điểm gãy trước khi ra mắt dự án** - Áp dụng tư duy đảo ngược và nhìn trước tương lai để phát hiện sớm các kịch bản thất bại tiềm ẩn, điểm nghẽn thực thi và giả định ngầm trước khi dự án khởi chạy.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Running Pre-Mortem Analyses to Surface Failure Modes Before Launch** (**Phân tích Pre-Mortem tìm điểm gãy trước khi ra mắt dự án**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Before greenlighting a major product launch, market expansion, migration, or capital commitment.
- When team optimism or groupthink is suppressing legitimate technical, operational, or market doubts.
- When stakes are high and failure would be costly, public, or hard to reverse.

**Sample Prompts (EN / VI):**
- *"Use `res-premortem-inversion-thinking` to execute Running Pre-Mortem Analyses to Surface Failure Modes Before Launch for my current project."*
- *"Áp dụng skill `res-premortem-inversion-thinking` (Phân tích Pre-Mortem tìm điểm gãy trước khi ra mắt dự án) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Running Pre-Mortem Analyses to Surface Failure Modes Before Launch."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Prospective Hindsight: Assume the project has already failed catastrophically 12 months from now to legitimize critical thinking.
- Psychological Safety via Inversion: Asking 'why did it fail?' bypasses defensiveness better than asking 'could this fail?'.
- Actionable Prevention: Every surfaced failure mode must map to a concrete owner, preventive control, or kill-switch trigger.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Initiative Summary** | Scope, timeline, goals, and key milestones of the planned launch or project. |
| **Success Criteria** | Specific metrics that define success at 3, 6, and 12 months post-launch. |
| **Dependencies & Stakeholders** | Critical teams, vendors, systems, and external partners required for execution. |
| **Failure Horizon** | Future date (e.g., 6 or 12 months post-launch) used as the imaginary failure vantage point. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Initiative Summary": "<Scope, timeline, goals, and key milestones of th>",
  "Success Criteria": "<Specific metrics that define success at 3, 6, an>",
  "Dependencies & Stakeholders": "<Critical teams, vendors, systems, and external p>",
  "Failure Horizon": "<Future date (e.g., 6 or 12 months post-launch) u>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Set the Failure Premise
  - Frame the exercise explicitly: 'It is [Failure Horizon], and this initiative has failed completely. What happened?'
  - Separate failure lenses: Technical/Operational, Market/Customer, Financial/Unit Economics, and Organizational/Legal.

### Step 2: Generate Independent Failure Narratives
  - Brainstorm distinct, specific failure scenarios across all four lenses without filtering for politeness.
  - Include both acute shocks (outage, regulatory block) and chronic drags (slow adoption, silent churn, scope creep).

### Step 3: Score Risk Priority (Likelihood x Severity x Detectability)
  - Rate each failure mode on Likelihood (1-5), Severity (1-5), and Detection Difficulty (1-5).
  - Rank top failure modes by composite risk score to focus mitigation effort where it matters most.

### Step 4: Design Preventive Controls and Contingencies
  - For top-ranked risks, define pre-launch preventive actions that reduce likelihood.
  - Define post-launch contingency playbooks and rollback triggers that cap severity if the risk materializes.

### Step 5: Assign Owners and Go/No-Go Gates
  - Assign a single named owner and deadline to each pre-launch mitigation.
  - Establish explicit Go/No-Go criteria that must pass before launch.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Risk Priority Number (RPN): RPN = Likelihood (1-5) x Severity (1-5) x Undetectability (1-5); any item with RPN >= 45 or Severity = 5 requires mandatory mitigation.
- Specificity Rule: Reject vague risks like 'poor execution'; rewrite as observable events ('onboarding drop-off exceeds 40% due to KYC timeout').
- Kill-Switch Rule: Every high-severity risk must have a pre-committed quantitative trigger to pause or roll back.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Turning the premortem into a performative rubber-stamp exercise with mild, easily solved risks.
- [!] Listing dozens of risks without prioritizing them or assigning pre-launch owners.
- [!] Ignoring organizational or political failure modes (e.g., unclear ownership, sales misalignment) in favor of purely technical ones.

### Verification Checklist
- [ ] Categorized failure narrative log spanning technical, market, financial, and org dimensions.
- [ ] Scored risk register with RPN rankings.
- [ ] Pre-launch prevention plan with owners and due dates.
- [ ] Post-launch early-warning triggers and rollback/kill-switch thresholds.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/res-premortem-inversion-thinking.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\res-premortem-inversion-thinking` (Windows) or `~/.gemini/config/plugins/res-premortem-inversion-thinking` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/res-premortem-inversion-thinking/` into `.agents/skills/res-premortem-inversion-thinking` or `.claude/skills/res-premortem-inversion-thinking`.

### Repository Layout / Cấu trúc tệp
```text
res-premortem-inversion-thinking/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/res-premortem-inversion-thinking/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
