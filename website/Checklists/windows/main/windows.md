> [!important]  
> **Notice:**  
> I have not finished organizing this checklist, so please go with `server.md` instead.  
> **DO NOT USE UNDER ANY CIRCUMSTANCES, UNLESS YOU WISH TO PLACE YOUR TRUST IN DAVYN.**


### Windows

### Desktop

- Remove backdoors  
  Open resmon.exe → Network → port
- Change user password  
  Open "Computer Management" → "Local Users and Groups" → "Users" → <USERNAME>
- Disable SMB2 protocal powershell (past)
  ```powershell
  Get-SmbServerConfiguration | Select EnableSMB2Protocol
  Set-SmbServerConfiguration -EnableSMB2Protocol $false
  ```
- Disable outdated SMB1 in powershell (past)
  ```powershell
  Disable-WindowsOptionalFeature -Online -FeatureName "SMB1Protocol"
  ```
- Turn on virus protection  
  Open "Windows Security"
- Install Updates  
  Open "Settings" → "Windows Updates" → "Check for updates"
- Remove unauthorized applications  
  Open "Settings" → "Installed Apps"  
  **Legitimate apps**
  - Google Chrome
  - Microsoft Edge
  - Microsoft Visual C++ 2015-2022
  - Microsoft Visual C++ 2015-2022
  - Notepad++ (64-bit x64)
  - VMware Tools

- Enable automatic updates  
  Open services.msc → "Windows Update" → "Startup Type" → "Automatic"
- Enable automatic updates powershell
  ```powershell
  Set-Service -Name wuauserv -StartupType Automatic
  Start-Service -Name wuauserv
  ```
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
- Password Policy Power (Dose not do last 3 or mine audit)
  ```powershell
  net accounts /minpwlen:12
  net accounts /minpwage:7
  net accounts /maxpwage:90
  net accounts /uniquepw:5
  ```
- Anything to do with auditing  
  Open secpol.msc → "Security Settings" → "Account Policies" → "Account Lockout Policy"
  - Account lockout duration: 30m
  - Account lockout threshold: 6
  - Allow Administrator account lockout: true
  - Reset account lockout counter after: 30m
- Account Lockout Powershell (Dose not do Abministrator account lockout)
  ```Powershell
  net accounts /lockoutthreshold:6
  net accounts /lockoutduration:30
  net accounts /lockoutwindow:30
  ```
-Press the Windows key + R and search secpol.msc > Advanced Audit Policy – Configuration > System Audit
Policies – Local Group Policy Object > Account Logon > Audit Credential Validation > check the box Configure the
following audit events: and Success > Apply > OK
- Everyone may not access this computer from the network  
  Open secpol.msc → "Security Settings" → "Local Policies" → "User Rights Assignment"
  → "Access this computer from the network", remove "everyone"
- Remove Everyone Powershell
  ```Powershell
  Set-ItemProperty `
  -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Lsa" `
  -Name "EveryoneIncludesAnonymous" `
  -Type DWord -Value 0
  ```
- Don't let everyone permissions apply to anonymous users  
  Open secpol.msc → "Security Settings" → "Local Policies" → "Security Options"
  → "Network Access: Let Everyone permissions apply to anonymous users" → "Disable"
- Windows Defender does not exclude .exe files  
  Options:
  1. Open settings → "Windows Security" → "Scan Options" → "Scan" → "Select exclusions in the scan report" → ".exe" → "Remove (both)"
  2. Open "gpedit.msc" → "Local Computer Policy" → Computer Configuration → Administrative Templates → Windows Components → Microsoft Defender Antivirus → Exclusions → Extension Exclusions → "Not Configured is selected" → "OK"
- Remove backdoor
  ```powershell
  where.exe bd.exe
  taskkill /f /IM bd.exe
  remove-item -force <PATH>
  ```
- File sharing not enabled for $USERS
  Open fsmgmt.msc → Shares → $USERS → "Stop Sharing"
- Stop Sharing Powershell
  ```Powershell
  Remove-SmbShare -Name '$USERS' -Force
  ```
- Audit account login events on failure
  Open secpol.msc → "Security Settings" → "Local Policies" → "Audit Policies"
  failure on everything
- Remove CCleaner, may be on desktop
  ```powershell
  set-location ~/Desktop
  remove-item -force CCleaner.exe
  ```
- Notepad++ has been updated  
  Just reinstall at (Google `notepad++` and install normally)
  At [Notepad++](https://notepad-plus-plus.org/downloads/)
- Update Powershell
  ```Powershell
  winget upgrade --id Notepad++.Notepad++ -e
  ```
- Microsoft network client: Digitally sign communications (always)  
  Open secpol.msc → Local Policies → Security Options → Microsoft network client: Digitally sign communications always (always) → Enabled
- The guest account is not enabled  
  Computer Management → Local Users and Groups → Users → Guest → Account is disabled → Apply

- Find plain text passwords and suspicious files
```pwsh
winget install sharkdp.fd
winget install BurntSushi.ripgrep.MSVC
# Reload powershell
fd -i "(minesweeper|sharphound|hfs|aspx)"
rg "<PASSWORD_FROM_README>"
```

### FIX THIS!!!

### Davyn's wierd user stuff
- Veiwing
  ```powershel
  # View all users
  Get-LocalUser

  # View all groups
  Get-LocalGroup

  # View Administrators
  Get-LocalGroupMember -Group "Administrators"

  # Create a user
  New-LocalUser -Name "Username" -Password (Read-Host "Password" -AsSecureString)

  # Create a group
  New-LocalGroup -Name "GroupName"

  # Add user to group
  Add-LocalGroupMember -Group "GroupName" -Member "Username"

  # Remove user from group
  Remove-LocalGroupMember -Group "GroupName" -Member "Username"

  # Add administrator
  Add-LocalGroupMember -Group "Administrators" -Member "Username"

  # Remove administrator
  Remove-LocalGroupMember -Group "Administrators" -Member "Username"

  # Disable user
  Disable-LocalUser -Name "Username"

  # Enable user
  Enable-LocalUser -Name "Username"

  # Delete user
  Remove-LocalUser -Name "Username"
  - Remove User From Take ownership of files: Press the Windows key + R and search secpol.msc > Local Policies > User Rights Assignment > double-click Take ownership of files of other objects > user > Remove > Apply > OK

- Remove User from Mange auditing: Press the Windows key + R and search secpol.msc > Local Policies > User Rights Assignment > double-click Manage auditing and security log > user > Remove > Apply > OK

- Press the Windows key + R and search secpol.msc > Advanced Audit Policy – Configuration > System Audit Policies – Local Group Policy Object > Account Logon > Audit Credential Validation > check the box Configure the following audit events: and Success > Apply > OK
- Press the Windows key + R and search secpol.msc > Local Policies > Security Options > double-click Interactive logon: Don’t display last signed-in > Enabled > Apply > OK

- Disable "Password Never Expires" (All Users)
- Management → Local Users and Groups → Users → <EVERY_USER> → Password Never Expires → Disable
-  Remote desktop sharing is turned off Press the Windows key + R and search gpedit.msc > Computer Configuration > Administrative Templates > Windows Components > Remote Desktop Services > Remote Desktop Session Host > Connections > Allow users to connect remotely by using Remote Desktop Services > Disabled > Apply > O

-Press the Windows key + R and search services.msc > scroll down to Remote Registry. Double-click on the service. Next to Startup Type, change Automatic to Disabled. View the status of this service (Service Status). If the status is Running, click Stop > Apply > OK
