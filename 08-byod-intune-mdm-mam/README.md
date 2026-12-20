# 08 – BYOD Security with Microsoft Intune: TechSecure Innovations

Wrote a BYOD policy for a fictional company, then put it in place and tested it with Microsoft Intune.

## Policy
`TechSecure_BYOD_Policy.pdf` covers acceptable use, required device encryption (BitLocker, FileVault, native iOS/Android), authentication requirements, and privacy boundaries for employee-owned devices.

## Implementation
- **MDM:** Windows 10/11 compliance policy (BitLocker required, password rules, actions for noncompliance). Enrolled a Windows laptop and an Android phone through Company Portal
- **MAM:** Android app protection policy (`BYOD Mobile App Protection`) with an app PIN, work-account credentials, and cut/copy/paste limited to policy-managed apps
- Assigned the policies to the Finance, Marketing, Sales and Support groups

## Validation
`BYOD_Security_Control_Validation_Report.pdf` records the test cases. Examples: a compliant device gets access to Microsoft 365, and turning off the firewall makes Intune flag the device as noncompliant. It also includes MAM tests: copy/paste of corporate data into personal apps is blocked, and so is saving it to unauthorized storage.

## Files
- `TechSecure_BYOD_Policy.pdf`, `BYOD_Security_Control_Validation_Report.pdf`
- `screenshots/`: Intune configuration and device evidence
