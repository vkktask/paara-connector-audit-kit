# PAARA Pilot — One-Page Protocol

For practitioners piloting the PAARA Connector Audit Kit on a connector in their own environment. Prepared by Vivek Kumar, December 2026.

**What this is.** An adoption pilot, not a replication of the 13-connector audit. You apply the PAARA Connector Audit Kit to one connector you are authorised to assess, and document what it contributes to a real decision. The connector should be one in your own environment, that you are authorised to assess, where a real approval decision is in play, for example whether the kit changes your approval conditions.

**The kit version to use.** paara-connector-audit **1.2.3** — published on PyPI 6 Dec 2026 (`uvx paara-connector-audit`), listed on the Official MCP Registry as `io.github.vkktask/paara-connector-audit`. Source and coding rules: https://github.com/vkktask/paara-connector-audit-kit. Methodology paper: https://doi.org/10.2139/ssrn.6784078.

**Method — three steps.**
1. **Before you run the kit, write down your approval conditions as they stand** — what would have to be true for you to approve this connector, and what you already know or do not know about scopes, logging, and write access.
2. **Run the kit on the connector** and score it on the seven factors (F1 sensitive data, F2 aggregation, F3 credential, F4 logging, F5 prompt-injection exposure, F6 sharing, F7 action). Record the evidence snippet behind each factor from the connector's own documentation or configuration.
3. **Afterwards, write down your approval conditions again** — what changed, what did not, and what further evidence you still need before approval. Note anywhere the method needs improvement.

**What counts as complete.**
- A short write-up under your own name, wherever you normally publish, linking the kit and the paper, stating which decision it informed, what action follows — or why no change is needed — and where you disagreed with the kit.
- Public summaries exclude confidential information and disclose any assistance I provide.

**Publish-back agreement (agreed before you start).** Pilot support comes with one condition, agreed up front: you publish your write-up under your own name by the date we agree when your pilot starts (normally within three weeks), and the write-up carries this credit line in its first section:

> This assessment uses PAARA, created by Vivek Kumar. Kit: https://github.com/vkktask/paara-connector-audit-kit · Paper: https://doi.org/10.2139/ssrn.6784078

Your conclusions stay entirely yours, including where you disagree with the kit. In return, your write-up is linked from the kit repository's "Published pilot write-ups" list. You also agree that a dated copy of the published write-up may be archived as evidence of independent use. If the date slips, say so before it passes — a new date is fine, silence is not. A paste-ready write-up template is in [PILOT_WRITEUP_TEMPLATE.md](PILOT_WRITEUP_TEMPLATE.md).

**Credit and independence.** Your write-up stays yours, including your conclusions and limitations. I will link it from the kit repository. Findings that differ from mine are welcome — that is the point. This is an acknowledgement of your work, not co-authorship, and the role is unpaid — stated here so there are no surprises.

**Time.** About 30–45 minutes to score one connector, plus your write-up, at your own pace over two to three weeks. Questions go through the kit repository.

