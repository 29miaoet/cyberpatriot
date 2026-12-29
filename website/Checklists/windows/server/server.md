# Windows Server & Windows

### Menu

- [Updates](#updates)
- [Users](#users)
- [Systems Administration](#systems-administration)
- [Windows Defender](#defender)
- [Applications](#applications)
- [Services](#services)
- [Passwords and Auditing](#passwords-and-auditing)
- [Networking](#networking)

#### Updates

- Install Updates  
  Open "Settings" → "Windows Updates" → "Check for updates"

- Enable automatic updates  
  Open services.msc → "Windows Update" → "Startup Type" → "Automatic"
  Then, press the Windows key + R and search gpedit.msc → Computer Configuration → Administrative Templates → Windows Components → Windows Update → Manage end user experience → Right-click Configure Automatic Updates → Enabled → Apply → OK

#### Users

- Change user password  
  Open "Computer Management" → "Local Users and Groups" → "Users" → <USERNAME>

- Remove User From Take ownership of files: Press the Windows key + R and search secpol.msc → Local Policies → User Rights Assignment → double-click Take ownership of files of other objects → user → Remove → Apply → OK

- Remove User from Manage auditing: Press the Windows key + R and search secpol.msc → Local Policies → User Rights Assignment → double-click Manage auditing and security log → user → Remove → Apply → OK

#### Systems Administration

- Identify backdoors  
  Open resmon.exe → Network → port

- Remove backdoor

  ```powershell
  where.exe bd.exe
  taskkill /f /IM bd.exe
  remove-item -force <PATH>
  ```

- Don't let everyone permissions apply to anonymous users  
  Open secpol.msc → "Security Settings" → "Local Policies" → "Security Options"
  → "Network Access: Let Everyone permissions apply to anonymous users" → "Disable"

- File sharing not enabled for $USERS  
  Open fsmgmt.msc → Shares → $USERS → "Stop Sharing"

- Press the Windows key + R and search gpedit.msc → Computer Configuration → Administrative Templates → Windows Components → Credential User Interface → double-click Enumerate administrator accounts on elevation → Disabled → Apply → OK

- Press the Windows key + R and search secpol.msc → Local Policies → Security Options → double-click Interactive logon: Don’t display last signed-in → Enabled → Apply → OK

#### Defender

- Turn on virus protection  
  Open "Windows Security"

- Windows Defender does not exclude .exe files  
  Options:
  1. Open settings → "Windows Security" → "Scan Options" → "Scan" → "Select exclusions in the scan report" → ".exe" → "Remove (both)"
  2. Open "gpedit.msc" → "Local Computer Policy" → Computer Configuration → Administrative Templates → Windows Components → Microsoft Defender Antivirus → Exclusions → Extension Exclusions → "Not Configured is selected" → "OK"

- Windows smartscreen configured to warn or block  
  Press Control + R to open the run dialogue. Type in gpedit.msc → Computer Configuration → Administrative Templates → Windows Components → File Explorer → double-click on Defender SmartScreen → Enabled → Apply → OK

#### Applications

- Remove unauthorized applications  
  Open "Settings" → "Installed Apps"  
  **Legitimate apps**
  - Google Chrome
  - Microsoft Edge
  - Microsoft Visual C++ 2015-2022
  - Microsoft Visual C++ 2015-2022
  - Notepad++ (64-bit x64)
  - VMware Tools

- Remove CCleaner, may be on desktop
  ```powershell
  set-location ~/Desktop
  remove-item -force CCleaner.exe
  ```
- Notepad++ has been updated  
  Just reinstall at (Google `notepad++` and install normally)
  At [Notepad++](https://notepad-plus-plus.org/downloads/)

- Remove prohibitd MP3 files
  ```powershell
  set-location 'C:\Users\Public'
  remove-item -recurse -force Music
  ```

#### Services

> [!important]  
> These guidelines are general, the ones appended with `(if applicable)` are
> only to be done if the README states so, reckless use without consultation
> of the README may result in loss of points. Look in the "Critical Services"
> section of the README, only enable the services that appear there, **DISABLE**
> everything else.

- Enable SMB protocal powershell (if applicable)
  ```powershell
  Get-SmbServerConfiguration | Select EnableSMB2Protocol
  Set-SmbServerConfiguration -EnableSMB2Protocol $true
  ```
- Disable SMB protocal powershell (if applicable)
  ```powershell
  Get-SmbServerConfiguration | Select EnableSMB2Protocol
  Set-SmbServerConfiguration -EnableSMB2Protocol $false
  ```
- Disable outdated SMB1 in powershell (always)
  ```powershell
  Disable-WindowsOptionalFeature -Online -FeatureName "SMB1Protocol"
  ```
- Enable RDP protocal (if applicable)  
  Open "Settings" → "Remote Desktop" → On

- Disable RDP protocal (if applicable)  
  Open "Settings" → "Remote Desktop" → Off
  Then, press the Windows key + R and search gpedit.msc → Computer Configuration → Administrative Templates → Windows Components → Remote Desktop Services → Remote Desktop Session Host → Connections → Allow users to connect remotely by using Remote Desktop Services → Disabled → Apply → OK

- DNS server enabled (if applicable)  
  Open services.msc → DNS Server → Startup Type: automatic → Start

- DNS server disabled (if applicable)  
  Open services.msc → DNS Server → Startup Type: disabled → Stop

- RDP networth auth enabled (always)  
  Open sysdm.cpl → networkd → Allow connections only from computers running RDP with
  NLA (recommended)

- Remote Registry is disabled (if applicable)  
  Press the Windows key + R and search services.msc → scroll down to Remote Registry. Double-click on the service. Next to Startup Type, change Automatic to Disabled. View the status of this service (Service Status). If the status is Running, click Stop → Apply → OK

#### Passwords and Auditing

- Anything to do with passwords  
  Open secpol.msc → "Security Settings" → "Account Policies" → "Password Policy"
  - Enforce password history: 5
  - Maximum password age (user): 90
  - Maximum password age (admin): 30
  - Minimum password age: 7
  - Minimum password length: 12
  - Minimum password length audit: 12
  - Meet complexity requirements: true
  - Store using reversable encryption: false
  - Relax minimum password length limits: false

- Anything to do with auditing  
  Open secpol.msc → "Security Settings" → "Account Policies" → "Account Lockout Policy"
  - Account lockout duration: 30m
  - Account lockout threshold: 3-10 or 6
  - Allow Administrator account lockout: true
  - Reset account lockout counter after: 30m

- Audit account login events on failure  
  Open secpol.msc → "Security Settings" → "Local Policies" → "Audit Policies"
  success & failure on everything

- Limit local use of blank passwords to console only
  Press the Windows key + R and search secpol.msc → Local Policies → Security Options → double-click Accounts: Limit local account use of blank passwords to console only → Enabled → Apply → OK

- Press the Windows key + R and search secpol.msc → Advanced Audit Policy – Configuration → System Audit Policies – Local Group Policy Object → Account Logon → Audit Credential Validation → check the box Configure the following audit events: and Success → Apply → OK

- Disable "Password Never Expires" (All Users)
- Management → Local Users and Groups → Users → <EVERY_USER> → Password Never Expires → Disable

- Find plain text passwords and suspicious files
```pwsh
winget install sharkdp.fd
winget install BurntSushi.ripgrep.MSVC
# Reload powershell
fd -i "(minesweeper|sharphound|hfs|aspx)"
rg "<PASSWORD_FROM_README>"
```

#### Networking

- Everyone may not access this computer from the network  
  Open secpol.msc → "Security Settings" → "Local Policies" → "User Rights Assignment"
  → "Access this computer from the network", remove "everyone"

- Simple TCP & IP stopped and disabled  
  Open services.msc → "Simple TCP IP" → "Disable"

- Microsoft network client: Digitally sign communications (always)  
  Open secpol.msc → Local Policies → Security Options → Microsoft network client: Digitally sign communications always (always) → Enabled
- The guest account is not enabled  
  Computer Management → Local Users and Groups → Users → Guest → Account is disabled → Apply

- Show listening ports

  ```cmd
  Get-NetTCPConnection -State Listen | Select-Object LocalAddress, LocalPort, OwningProcess, @{Name="ProcessName"; Expression={(Get-Process -Id $_.OwningProcess).ProcessName}} | Format-Table -AutoSize
  ```
