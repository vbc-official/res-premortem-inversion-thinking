---
name: res-premortem-inversion-thinking
description: >-
  Use when: Before greenlighting a major product launch, market expansion, migration, or capital commitment. Applies prospective hindsight and inversion thinking to surface hidden failure modes, execution bottlenecks, and unstated assumptions before a project launches. Produces: Categorized failure narrative log spanning technical, market, financial, and org dimensions. | Kích hoạt khi cần: Phân tích Pre-Mortem tìm điểm gãy trước khi ra mắt dự án - Áp dụng tư duy đảo ngược và nhìn trước tương lai để phát hiện sớm các kịch bản thất bại tiềm ẩn, điểm nghẽn thực thi và giả định ngầm trước khi dự án khởi chạy..
---

# Running Pre-Mortem Analyses to Surface Failure Modes Before Launch (Phân tích Pre-Mortem tìm điểm gãy trước khi ra mắt dự án)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** Research, Learning & Critical Thinking | **Repository:** `vbc-official/res-premortem-inversion-thinking`
> **VI Summary:** Áp dụng tư duy đảo ngược và nhìn trước tương lai để phát hiện sớm các kịch bản thất bại tiềm ẩn, điểm nghẽn thực thi và giả định ngầm trước khi dự án khởi chạy.

## 1. When to Use / Khi nào kích hoạt
- Before greenlighting a major product launch, market expansion, migration, or capital commitment.
- When team optimism or groupthink is suppressing legitimate technical, operational, or market doubts.
- When stakes are high and failure would be costly, public, or hard to reverse.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Prospective Hindsight: Assume the project has already failed catastrophically 12 months from now to legitimize critical thinking.
- Psychological Safety via Inversion: Asking 'why did it fail?' bypasses defensiveness better than asking 'could this fail?'.
- Actionable Prevention: Every surfaced failure mode must map to a concrete owner, preventive control, or kill-switch trigger.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Initiative Summary** | Scope, timeline, goals, and key milestones of the planned launch or project. |
| **Success Criteria** | Specific metrics that define success at 3, 6, and 12 months post-launch. |
| **Dependencies & Stakeholders** | Critical teams, vendors, systems, and external partners required for execution. |
| **Failure Horizon** | Future date (e.g., 6 or 12 months post-launch) used as the imaginary failure vantage point. |

## 4. Step-by-Step Workflow / Quy trình thực hiện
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

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- Risk Priority Number (RPN): RPN = Likelihood (1-5) x Severity (1-5) x Undetectability (1-5); any item with RPN >= 45 or Severity = 5 requires mandatory mitigation.
- Specificity Rule: Reject vague risks like 'poor execution'; rewrite as observable events ('onboarding drop-off exceeds 40% due to KYC timeout').
- Kill-Switch Rule: Every high-severity risk must have a pre-committed quantitative trigger to pause or roll back.

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Turning the premortem into a performative rubber-stamp exercise with mild, easily solved risks.
- [!] Listing dozens of risks without prioritizing them or assigning pre-launch owners.
- [!] Ignoring organizational or political failure modes (e.g., unclear ownership, sales misalignment) in favor of purely technical ones.

### Verification Checklist
- [ ] Categorized failure narrative log spanning technical, market, financial, and org dimensions.
- [ ] Scored risk register with RPN rankings.
- [ ] Pre-launch prevention plan with owners and due dates.
- [ ] Post-launch early-warning triggers and rollback/kill-switch thresholds.
