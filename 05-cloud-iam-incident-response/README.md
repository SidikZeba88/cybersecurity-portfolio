# 05 – Cloud IAM & Incident Response: SecureCart Inc.

Fixed the identity-security findings from an audit of a fictional company's Microsoft Entra ID / Microsoft 365 tenant, then built and tested an incident response plan.

## Identity & access management
- **Least privilege:** removed Global Administrator from an IT analyst and assigned User Administrator instead
- **Group hygiene:** took unauthorized IT staff out of the `Finance_Users` group
- **Guest access:** created a `Marketing_Contractors` group and restricted external users' directory access

## Conditional Access
- **MFA** enforcement, **location-based blocking** (named locations: blocked countries) and session controls
- Policies include *Block High_Risk Regions* and *Global MFA Enforcement*

## Incident response (NIST 800-61)
- Ran a **phishing simulation**: an "URGENT: Overdue Invoice" email to a test user
- Investigated with **Entra ID sign-in logs**, **Microsoft Defender for Office 365** quarantine and **Tenant Allow/Block Lists**
- Contained the incident by disabling the account and forcing a password reset

## Files
- `Cloud_Security_Implementation_Report.docx`: full report
- `screenshots/`: evidence, steps 01–16
