# ClearCheck KYC Remediation Review

![Compliance summary](images/dashboard.png)

I built this project to practise a customer due-diligence data quality review. The case uses 500 fictional customer records and a small set of transparent KYC rules. The goal is to turn incomplete records into a prioritised remediation queue that an operations team can work through.

## Business question

Which customer files need attention first, and what type of evidence is most often missing or out of date?

## What I used

- Excel for the summary, queue and documented rules
- SQL for repeatable completeness checks
- CSV inputs and outputs so the logic is easy to review

## Main findings

- 71 customers were assigned high remediation priority.
- The most common exception was review overdue (138 customers).
- High priority is driven by either several open issues or an open issue on a high-risk customer.
- The queue separates data completeness from final compliance judgement. A reviewer still needs to confirm the evidence.

## Repository guide

- `data/customer_due_diligence.csv` is the fictional customer file.
- `kyc_checks.sql` contains the review logic.
- `outputs/remediation_queue.csv` is the prioritised output.
- `clearcheck_kyc_review.xlsx` contains the dashboard, full queue and rule definitions.

## Review rules

I checked ID expiry, address verification, source-of-funds evidence for high-risk or PEP customers, risk-based review timing, and beneficial-owner completeness for companies. I kept each rule visible so a reviewer can challenge the thresholds.

## Limitations

The case does not include document images, sanctions screening, name matching, ownership chains or case-management history. It is a data-quality and workflow project, not a complete AML system.

## Data note

All customer records are synthetic and were created specifically for this portfolio project.
