# 04 – Security Assessment (MITRE ATT&CK + STRIDE) & Cryptography

A security assessment for XYZ Corp, a fictional global financial-services company running hybrid on-premises and Azure infrastructure.

## Highlights
- **Gap analysis with MITRE ATT&CK**: techniques such as phishing (T1566), exploiting public-facing apps (T1190), valid accounts (T1078), privilege escalation (T1068) and lateral movement (T1021)
- **STRIDE threat modeling** of the environment
- Redesigned the architecture on **Zero Trust** and **defense-in-depth** principles: segmentation, NGFW, EDR, centralized SIEM and Azure-native security (`network_security_architecture.png`)
- Designed a **cryptographic solution** for internal messaging with AES, RSA, hashing and digital signatures, demonstrated in **CyberChef**

## VeraCrypt lab
Created an AES-encrypted container (SHA-512 hash) with VeraCrypt in a Windows VM. See `veracrypt-screenshots/`, steps 01–08.

## Files
- `Security_Assessment_MITRE_STRIDE_Cryptography.docx`: full report
- `network_security_architecture.png` and `Current_Network_Diagram.pptx`: architecture diagrams
- `veracrypt-screenshots/`: encryption lab
