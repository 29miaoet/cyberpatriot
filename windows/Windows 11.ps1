#User Account Crap
#see them all: Get-LocalUser

Add-LocalGroupMember -Group "Administrators" -Member "Username"
# Add a user to the Administrators group (replace "Username" with the actual username).

Set-LocalUser -Name "Username" -Password "NewPassword"
# Set a password for a local user (replace "Username" with the actual username and "NewPassword" with the desired password).

Disable-LocalUser -Name "Username"
# Disable a local user account (replace "Username" with the actual username).

Remove-LocalUser -Name "Username"
# Remove a local user account (replace "Username" with the actual username).



Get-LocalUser | Where-Object { $_.Name -ne "ExcludedUser" } | Set-LocalUser -PasswordNeverExpires $false
#make all local user accounts have passwords that expire, except for the excluded user(YOU See in the read me(also Check the read me to see if they want this).





#Windows Security stuff
Remove-MpPreference -ExclusionExtension ".exe"
#Revmore exe from overlookin windows scanes








#password policy
#see them all: net accounts

net accounts /uniquepw:5
#Enforce password history: 5
#or Length of password history maintained

net accounts /maxpwage:90
#Maximum password age: 90

net accounts /minpwage:7
#Minimum password age: 7

net accounts /minpwlen:12
#Minimum password length: 12

Set-ItemProperty ` -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Lsa" ` -Name LimitBlankPasswordUse ` -Value 1
#Accounts: Limit local account use of blank passwords to console logon only

#Allow Administrator account lockout is somthing you have to do your self.
Write-Host "[IMPORTANT] " -ForegroundColor Red -NoNewline
Write-Host "Please check if the " -ForegroundColor White -NoNewline
Write-Host "Administrator account lockout " -ForegroundColor Yellow -NoNewline
Write-Host "is enabled. " -ForegroundColor Green -NoNewline
Write-Host "Enable it if the read me sese so and" -ForegroundColor Blue
Write-Host "disapeble it if it sais so." -ForegroundColor Magenta
Write-Host "Open " -ForegroundColor White -NoNewline
Write-Host "secpol.msc " -ForegroundColor Cyan -NoNewline
Write-Host "→ " -ForegroundColor DarkGray -NoNewline
Write-Host "Security Settings " -ForegroundColor Yellow -NoNewline
Write-Host "→ " -ForegroundColor DarkGray -NoNewline
Write-Host "Account Policies " -ForegroundColor Green -NoNewline
Write-Host "→ " -ForegroundColor DarkGray -NoNewline
Write-Host "Account Lockout Policy" -ForegroundColor Magenta


#Chesck if the password policy is applied correctly
net accounts

#Chesck the additional settings
secedit /export /cfg "$env:TEMP\check.inf" /areas SECURITYPOLICY



Select-String -Path "$env:TEMP\check.inf" -Pattern `
    "PasswordComplexity",
    "ClearTextPassword"

#More additional settingss cheack
Get-ItemProperty "HKLM:\SYSTEM\CurrentControlSet\Control\SAM" |
    Select-Object MinimumPasswordLengthAudit, RelaxMinimumPasswordLengthLimits



    
# Set minimum password length audit to 12
New-ItemProperty ` -Path "HKLM:\SYSTEM\CurrentControlSet\Control\SAM" ` -Name "MinimumPasswordLengthAudit" ` -Value 12 ` -PropertyType DWord ` -Force
# Set minimum password length audit to 12

New-ItemProperty ` -Path "HKLM:\SYSTEM\CurrentControlSet\Control\SAM" ` -Name "RelaxMinimumPasswordLengthLimits" ` -Value 0 ` -PropertyType DWord ` -Force
# Disable relaxed minimum password length limits

$cfg = "$env:TEMP\secpol.inf"
$db  = "$env:TEMP\secpol.sdb"
secedit /export /cfg $cfg /areas SECURITYPOLICY
$content = Get-Content $cfg -Raw
if ($content -match '(?m)^PasswordComplexity\s*=') {
    $content = $content -replace '(?m)^PasswordComplexity\s*=\s*\d+', 'PasswordComplexity = 1'
}
else {
    $content += "`r`nPasswordComplexity = 1"
}

# ClearTextPassword
if ($content -match '(?m)^ClearTextPassword\s*=') {
    $content = $content -replace '(?m)^ClearTextPassword\s*=\s*\d+', 'ClearTextPassword = 0'
}
else {
    $content += "`r`nClearTextPassword = 0"
}
Set-Content $cfg $content -Encoding Unicode
secedit /configure /db $db /cfg $cfg /areas SECURITYPOLICY
# Enable password complexity and disable reversible encryption




    
#lock out policy/ failed login attempts.
#see tham all: net accounts

net accounts /lockoutduration:30
#lockout duration: 30 minutes

net accounts /lockoutwindow:30
#lockout window: 30 minutes

net accounts /lockoutthreshold:6
#lockout threshold: 6



#Audit Policy 
#see them all: auditpol /get /category:*

auditpol /set /subcategory:"Logon" /success:enable /failure:enable
#Record both successful/failed logon attempts on the local system.

auditpol /set /subcategory:"Logoff" /success:enable
#Record successful logoff events on the local system.

auditpol /set /subcategory:"Account Lockout" /success:enable /failure:enable
#Record both successful and failed audit events.

auditpol /set /subcategory:"User Account Management" /success:enable /failure:enable
#Turns on security logging for both successful and failed user account changes on local machine.

auditpol /set /subcategory:"Security Group Management" /success:enable /failure:enable
#Logs both successful and failed changes to security groups in Security event log.

auditpol /set /subcategory:"Policy Change" /success:enable /failure:enable
#Logs both successful and failed events for the "Policy Change" subcategory on local system.

auditpol /set /subcategory:"Credential Validation" /success:enable /failure:enable
#Logs both successful and failed credential validation attempts in Security event log.



#Services Hardening (Look AT THE READ ME FOR THIS!!!)
#see them all: Get-Service | Select-Object Name, StartType, Status | Format-Table -AutoSize

# Remote Registry
Stop-Service RemoteRegistry -Force
Set-Service RemoteRegistry -StartupType Disabled

# Fax
Stop-Service Fax -Force -ErrorAction SilentlyContinue
Set-Service Fax -StartupType Disabled

# Xbox services (if present)
Get-Service Xbox* | Set-Service -StartupType Disabled

#Shares.
#see them all: Get-SmbShare.

Get-SmbShare
#Make this ask them if they thinck it should be removed or not. (with y/n/d=did_not_work).
#Try not to remove the default shares like ADMIN$, C$, IPC$.


#RDP Settings
(Get-ItemProperty ` "HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server").fDenyTSConnections
#check if RDP is enabled or disabled (usless you want to disable it onless the read me says to do so).

Set-ItemProperty `
-Path "HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server" ` -Name fDenyTSConnections ` -Value 0
#Enable RDP (Remote Desktop Protocol).

Set-ItemProperty `
-Path "HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server" ` -Name fDenyTSConnections ` -Value 1
#Disable RDP (Remote Desktop Protocol).


#Enable Network Level Authentication (also see the read me for this!!!(also also reboot after this)).
Set-ItemProperty ` -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server\WinStations\RDP-Tcp" ` -Name UserAuthentication ` -Value 1
#Enable

Get-ItemProperty ` "HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server\WinStations\RDP-Tcp" | Select-Object UserAuthentication
#Check if Network Level Authentication is enabled=1 or disabled=0 (usless you want to disable it onless the read me says to do so)

#funtions checks for lockout duration. It will check if the lockout duration is set to 30 minutes. If not, it will prompt the user to set it to 30 minutes. If the user chooses to set it, it will run the command to set the lockout duration to 30 minutes. If the user chooses not to set it, it will display a message indicating that the action was canceled. If the user chooses "d" (did not work), it will display a message indicating that the lockout duration setting did not work and that they should investigate or set it manually.
#function checks lockout duration
function Check_lockoutDuration {
    $accounts = net accounts
    $duration = ($accounts | Select-String "Lockout duration").ToString()
    if ($duration -match ':\s*(\d+)') {
        $value = $Matches[1]

        if ([int]$value -eq 30) {
            Write-Host "Account lockout duration Set, $value min" -ForegroundColor Green
        }
        else {
            Write-Host "Account lockout duration notset, invalid ($value min)" -ForegroundColor Red
            #Fix code run
            fixCodeDuration
        }
    }
    else {
        Write-Host "Account lockout duration notset, invalid" -ForegroundColor Red
        #Fix code run    
        fixCodeDuration
    }
}
function fixCodeDuration {
    do {
        $response = Read-Host "Do you want to set the Lockout Duration? (y/n/d=did_not_work)"
    } until ($response -in 'y', 'n', 'd')

    if ($response -eq 'y') {
        Write-Host "Setting lockout duration..." -ForegroundColor Green
        net accounts /lockoutduration:30
    } elseif ($response -eq 'n') {
        Write-Host "Action canceled." -ForegroundColor Red
    }else {
        Write-Host "Lockout duration setting did not work. We will shup up pleaes try to find out why and fix it or do it manually." -ForegroundColor Yellow
    }
}
#function checks lockout threshold
function Check_lockoutThreshold {
    $accounts = net accounts
    $threshold = ($accounts | Select-String "Lockout threshold").ToString()

    if ($threshold -match ':\s*(\d+)') {
        $value = $Matches[1]

        if ([int]$value -eq 6) {
            Write-Host "Account lockout threshold Set, $value attempts" -ForegroundColor Green
        }
        else {
            Write-Host "Account lockout threshold notset, invalid ($value attempts)" -ForegroundColor Red
            # Fix code run
            fixCodeThreshold
        }
    }
    else {
        Write-Host "Account lockout threshold notset, invalid" -ForegroundColor Red
        # Fix code run
        fixCodeThreshold
    }
}
function fixCodeThreshold {
    do {
        $response = Read-Host "Do you want to set the Lockout Threshold? (y/n/d=did_not_work)"
    } until ($response -in 'y', 'n', 'd')

    if ($response -eq 'y') {
        Write-Host "Setting lockout threshold..." -ForegroundColor Green
        net accounts /lockoutthreshold:6
    }
    elseif ($response -eq 'n') {
        Write-Host "Action canceled." -ForegroundColor Red
    }
    else {
        Write-Host "Lockout threshold setting did not work. Please investigate or set it manually." -ForegroundColor Yellow
    }
}
#function checks lockout window
function Check_lockoutWindow {
    $accounts = net accounts
    $window = ($accounts | Select-String "Lockout observation window").ToString()

    if ($window -match ':\s*(\d+)') {
        $value = $Matches[1]

        if ([int]$value -eq 30) {
            Write-Host "Account lockout observation window Set, $value min" -ForegroundColor Green
        }
        else {
            Write-Host "Account lockout observation window notset, invalid ($value min)" -ForegroundColor Red
            # Fix code run
            fixCodeWindow
        }
    }
    else {
        Write-Host "Account lockout observation window notset, invalid" -ForegroundColor Red
        # Fix code run
        fixCodeWindow
    }
}
function fixCodeWindow {
    do {
        $response = Read-Host "Do you want to set the Lockout Observation Window? (y/n/d=did_not_work)"
    } until ($response -in 'y', 'n', 'd')

    if ($response -eq 'y') {
        Write-Host "Setting lockout observation window..." -ForegroundColor Green
        net accounts /lockoutwindow:30
    }
    elseif ($response -eq 'n') {
        Write-Host "Action canceled." -ForegroundColor Red
    }
    else {
        Write-Host "Lockout observation window setting did not work. Please investigate or set it manually." -ForegroundColor Yellow
    }
}


#funtions check for password policy settings. It will check if the password policy settings are set to the desired values. If not, it will prompt the user to set them. If the user chooses to set them, it will run the commands to set the password policy settings. If the user chooses not to set them, it will display a message indicating that the action was canceled. If the user chooses "d" (did not work), it will display a message indicating that the password policy settings did not work and that they should investigate or set them manually.
#functrion enforce password history
function Check_PasswordHistory {
    $accounts = net accounts
    $history = ($accounts | Select-String "Length of password history").ToString()

    if ($history -match ':\s*(\d+)') {
        $value = $Matches[1]

        if ([int]$value -eq 5) {
            Write-Host "Enforce password history Set, $value" -ForegroundColor Green
        }
        else {
            Write-Host "Enforce password history notset, invalid ($value)" -ForegroundColor Red
            # Fix code run
            fixCodeHistory
        }
    }
    else {
        Write-Host "Enforce password history notset, invalid" -ForegroundColor Red
        # Fix code run
        fixCodeHistory
    }
}
function fixCodeHistory {
    do {
        $response = Read-Host "Do you want to set the Password History? (y/n/d=did_not_work)"
    } until ($response -in 'y', 'n', 'd')

    if ($response -eq 'y') {
        Write-Host "Setting password history..." -ForegroundColor Green
        net accounts /uniquepw:5
    }
    elseif ($response -eq 'n') {
        Write-Host "Action canceled." -ForegroundColor Red
    }
    else {
        Write-Host "Password history setting did not work. Please investigate or set it manually." -ForegroundColor Yellow
    }
}
#function Check Max Password Age
function Check_MaxPasswordAge {
    $accounts = net accounts
    $age = ($accounts | Select-String "Maximum password age").ToString()

    if ($age -match ':\s*(\d+)') {
        $value = $Matches[1]

        if ([int]$value -eq 90) {
            Write-Host "Maximum password age Set, $value days" -ForegroundColor Green
        }
        else {
            Write-Host "Maximum password age notset, invalid ($value days)" -ForegroundColor Red
            fixCodeMaxAge
        }
    }
    else {
        Write-Host "Maximum password age notset, invalid" -ForegroundColor Red
        fixCodeMaxAge
    }
}
function fixCodeMaxAge {
    do {
        $response = Read-Host "Do you want to set the Maximum Password Age? (y/n/d=did_not_work)"
    } until ($response -in 'y', 'n', 'd')

    if ($response -eq 'y') {
        Write-Host "Setting maximum password age..." -ForegroundColor Green
        net accounts /maxpwage:90
    }
    elseif ($response -eq 'n') {
        Write-Host "Action canceled." -ForegroundColor Red
    }
    else {
        Write-Host "Maximum password age setting did not work. Please investigate or set it manually." -ForegroundColor Yellow
    }
}
#function Check Min Password Age
function Check_MinPasswordAge {
    $accounts = net accounts
    $age = ($accounts | Select-String "Minimum password age").ToString()

    if ($age -match ':\s*(\d+)') {
        $value = $Matches[1]

        if ([int]$value -eq 7) {
            Write-Host "Minimum password age Set, $value days" -ForegroundColor Green
        }
        else {
            Write-Host "Minimum password age notset, invalid ($value days)" -ForegroundColor Red
            fixCodeMinAge
        }
    }
    else {
        Write-Host "Minimum password age notset, invalid" -ForegroundColor Red
        fixCodeMinAge
    }
}
function fixCodeMinAge {
    do {
        $response = Read-Host "Do you want to set the Minimum Password Age? (y/n/d=did_not_work)"
    } until ($response -in 'y', 'n', 'd')

    if ($response -eq 'y') {
        Write-Host "Setting minimum password age..." -ForegroundColor Green
        net accounts /minpwage:7
    }
    elseif ($response -eq 'n') {
        Write-Host "Action canceled." -ForegroundColor Red
    }
    else {
        Write-Host "Minimum password age setting did not work. Please investigate or set it manually." -ForegroundColor Yellow
    }
}
#function Check Min Password Length
function Check_MinPasswordLength {
    $accounts = net accounts
    $length = ($accounts | Select-String "Minimum password length").ToString()

    if ($length -match ':\s*(\d+)') {
        $value = $Matches[1]

        if ([int]$value -eq 12) {
            Write-Host "Minimum password length Set, $value characters" -ForegroundColor Green
        }
        else {
            Write-Host "Minimum password length notset, invalid ($value characters)" -ForegroundColor Red
            fixCodeMinLength
        }
    }
    else {
        Write-Host "Minimum password length notset, invalid" -ForegroundColor Red
        fixCodeMinLength
    }
}
function fixCodeMinLength {
    do {
        $response = Read-Host "Do you want to set the Minimum Password Length? (y/n/d=did_not_work)"
    } until ($response -in 'y', 'n', 'd')

    if ($response -eq 'y') {
        Write-Host "Setting minimum password length..." -ForegroundColor Green
        net accounts /minpwlen:12
    }
    elseif ($response -eq 'n') {
        Write-Host "Action canceled." -ForegroundColor Red
    }
    else {
        Write-Host "Minimum password length setting did not work. Please investigate or set it manually." -ForegroundColor Yellow
    }
}


#Allow Administrator account lockout is somthing you have to do your self.
function allow_Administrator_lockout {

    Write-Host "[IMPORTANT] Please check if Administrator account lockout is enabled." -ForegroundColor Red
    Write-Host "Open secpol.msc → Security Settings → Account Policies → Account Lockout Policy" -ForegroundColor Cyan

    do {
        $response = Read-Host "Have you checked and set Administrator account lockout? (y/n)"
        Write-Host ""
    } until ($response -in 'y', 'n')

    if ($response -eq 'y') {
        Write-Host "Thank you for confirming." -ForegroundColor Green
    }
    else {
        Write-Host "Please check it. And update it if necessary." -ForegroundColor Blue
        Write-Host ""
        allow_Administrator_lockout2
    }
}

function allow_Administrator_lockout2 {

    do {
        $response = Read-Host "Have you checked it yet? (y/n)"
        Write-Host ""
    } until ($response -in 'y', 'n')

    if ($response -eq 'y') {
        Write-Host "Great!" -ForegroundColor Green
    }
    else {
        Write-Host "Ok? Please go check it. And update it if necessary." -ForegroundColor DarkYellow
        Write-Host ""
        allow_Administrator_lockout3
    }
}

function allow_Administrator_lockout3 {

    do {
        $response = Read-Host "Right now have you checked it? (y/n)"
        Write-Host ""
    } until ($response -in 'y', 'n')

    if ($response -eq 'y') {
        Write-Host "I Knew You Could Do It!!." -ForegroundColor Green
    }
    else {
        Write-Host "Come On Man, Woman, Other Creatures, Just Check It!" -ForegroundColor Yellow
        Write-Host ""
        allow_Administrator_lockout4
    }
}

function allow_Administrator_lockout4 {
    Write-Host ""
    Write-Host "This Is The Fourth Time. So Please Do It?" -ForegroundColor Yellow
    Write-Host ""

    do {
        $response = Read-Host "SO HAVE YOU CHECKED IT YET? (y/n)"
        Write-Host ""
    } until ($response -in 'y', 'n')

    if ($response -eq 'y') {
        Write-Host "Thanck you... ABOUT TIME!" -ForegroundColor Green
    }
    else {
        Write-Host "Really? You Have Got To BE KIDDING ME." -ForegroundColor DarkYellow
        Write-Host ""
        allow_Administrator_lockout5
    }
}

function allow_Administrator_lockout5 {
    Write-Host ""
    Write-Host "ALL RIGHT LET'S BE REASONABLE AND CHECK IT! SOUNDS GOOD?" -ForegroundColor DarkYellow
    Write-Host ""

    do {
        $response = Read-Host "OK HAVE YOU CHECKED IT?! (y/n)"
        Write-Host ""
    } until ($response -in 'y', 'n')

    if ($response -eq 'y') {
        Write-Host "FINALLY. THANK YOU." -ForegroundColor Green
    }
    else {
        Write-Host "O MY GOODNESS! WHAT IS WRONG WITH YOU?! WHY AREN'T YOU CHECKING IT?!" -ForegroundColor DarkYellow
        Write-Host ""
        allow_Administrator_lockout6
    }
}

function allow_Administrator_lockout6 {
    Write-Host "FINAL WARNING. I AM DONE ASKING." -ForegroundColor DarkYellow
    Write-Host ""

    do {
        $response = Read-Host "HAVE YOU CHECKED IT?! (y/n)"
        Write-Host ""
    } until ($response -in 'y', 'n')

    if ($response -eq 'y') {
        Write-Host "FINALLY. THANK YOU." -ForegroundColor Yellow
    }
    else {
        Write-Host "GET" -ForegroundColor DarkYellow
        Write-Host "OFF " -ForegroundColor Red
        Write-Host "YOUR ***" -ForegroundColor DarkMagenta
        Write-Host "AND CHEACK THEM NOW!!!" -ForegroundColor DarkRed
        Write-Host ""
        allow_Administrator_lockout7
    }
}

function allow_Administrator_lockout7 {
    Write-Host ""
    Write-Host "I HAVE ASKED YOU SEVEN TIMES." -ForegroundColor Red
    Write-Host ""
    Write-Host "SEVEN. WHOLE. TIMES." -ForegroundColor DarkRed
    Write-Host ""

    do {
        $response = Read-Host "HAVE YOU CHECKED IT YET?! (y/n)"
        Write-Host ""
    } until ($response -in 'y', 'n')

    if ($response -eq 'y') {
        Write-Host "OH THANK GOODNESS. FINALLY." -ForegroundColor Green
    }
    else {
        Write-Host "YOU ARE TESTING MY LAST BRAIN CELL." -ForegroundColor Cyan
        Write-Host ""
        allow_Administrator_lockout8
    }
}

function allow_Administrator_lockout8 {
    Write-Host ""
    Write-Host "I'M BEGGING YOU." -ForegroundColor Red
    Write-Host ""
    Write-Host "OPEN SECPOL.MSC. CLICK ACCOUNT LOCKOUT POLICY." -ForegroundColor DarkRed
    Write-Host ""

    do {
        $response = Read-Host "HAVE YOU DONE IT?! (y/n)"
        Write-Host ""
    } until ($response -in 'y', 'n')

    if ($response -eq 'y') {
        Write-Host "I CAN FINALLY REST." -ForegroundColor Green
    }
    else {
        Write-Host "DO I NEED TO DRAW YOU A MAP?!" -ForegroundColor Red
        Write-Host ""
        allow_Administrator_lockout9
    }
}

function allow_Administrator_lockout9 {
    Write-Host ""
    Write-Host "THIS IS GETTING RIDICULOUS." -ForegroundColor DarkRed
    Write-Host "I HAVE A FAMILY. I HAVE DREAMS. I HAVE OTHER POLICIES TO CHECK." -ForegroundColor Red
    Write-Host ""

    do {
        $response = Read-Host "FOR THE LOVE OF WINDOWS, AND FOR THE SAFTY OF YOUR FAMILY I WILL ASK ONCE AGAIN, HAVE YOU CHECKED IT YET?!!?!?! (y/n)"
        Write-Host ""
    } until ($response -in 'y', 'n')

    if ($response -eq 'y') {
        Write-Host "YOU BEAUTIFUL HUMAN BEING. THANK YOU. I WILL ONLY TAKE OUT YOUR SIBLING." -ForegroundColor Green
    }
    else {
    Write-Host "THAT'S IT. I WILL GO TELL M.WU IF YOU DON'T CHECK IT." -ForegroundColor Magenta
        Write-Host ""
        allow_Administrator_lockout10
    }
}

function allow_Administrator_lockout10 {
    Write-Host ""
    Write-Host "For My Safety, Your Safety, And The Safety Of All The People You Know.     " -ForegroundColor DarkRed
    Write-Host ""
    Write-Host "GO CHECK THE ADMINISTRATOR ACCOUNT LOCKOUT SETTINGS." -ForegroundColor Red
    Write-Host "OR ELSE EVERYONE IN WINNIPEG HAVe BETTER BE PRAYING THAT YOU CAN DISARM A NUCLEAR WEAPON." -ForegroundColor DarkRed
    Write-Host ""

    do {
        $response = Read-Host "HAVE YOU CHECKED ADMINISTRATOR ACCOUNT LOCKOUT?! (y/n)"
        Write-Host ""
    } until ($response -in 'y', 'n')

    if ($response -eq 'y') {
        Write-Host "FINALLY. MY WORK HERE IS DONE." -ForegroundColor Green
        Write-Host "YOU MAY NOW CONTINUE WITH YOUR LIFE. SORRY FOR THE RADIATION. CANCER." -ForegroundColor Cyan
    }
    else {
        Write-Host "I QUIT." -ForegroundColor Red
        Write-Host "I AM NO LONGER PAID ENOUGH FOR THIS. **** I AN'T PAID AT ALL" -ForegroundColor Magenta
        Write-Host "S" -ForegroundColor DarkRed
        while ($true) {
            lsd_screen
    }
}
}
function lsd_screen{

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# Create fullscreen window
$form = New-Object System.Windows.Forms.Form
$form.FormBorderStyle = 'None'
$form.WindowState = 'Maximized'
$form.TopMost = $true
$form.ShowInTaskbar = $false
$form.KeyPreview = $true

# Colors to cycle through (one solid color at a time)
$colors = @(
    [System.Drawing.Color]::Red,
    [System.Drawing.Color]::Blue,
    [System.Drawing.Color]::Lime,
    [System.Drawing.Color]::Yellow,
    [System.Drawing.Color]::Magenta,
    [System.Drawing.Color]::Cyan,
    [System.Drawing.Color]::White,
    [System.Drawing.Color]::Orange
)

$index = 0

# Change color every 150 milliseconds
$timer = New-Object System.Windows.Forms.Timer
$timer.Interval = 150

$timer.Add_Tick({
    $form.BackColor = $colors[$script:index]
    $script:index++

    if ($script:index -ge $colors.Count) {
        $script:index = 0
    }
})

# Press ESC to stop
$form.Add_KeyDown({
    if ($_.KeyCode -eq 'Escape') {
        $timer.Stop()
        $form.Close()
    }
})

$form.Add_Shown({
    $timer.Start()
})

[System.Windows.Forms.Application]::Run($form)
}

#funtion windows security check. It will check if the Windows Security service is running. If not, it will prompt the user to start it. If the user chooses to start it, it will run the command to start the service. If the user chooses not to start it, it will display a message indicating that the action was canceled. If the user chooses "d" (did not work), it will display a message indicating that the Windows Security service did not start and that they should investigate or start it manually.
#Revmore exe from overlookin windows scanses
function Check_DefenderExeExclusion {

    $preferences = Get-MpPreference -ErrorAction SilentlyContinue
    $excluded = $preferences.ExclusionExtension -contains ".exe"

    if ($excluded) {
        Write-Host "Windows Defender .exe exclusion not set correctly" -ForegroundColor Red
        fixCodeDefenderExe
    }
    else {
        Write-Host "Windows Defender .exe exclusion Set correctly" -ForegroundColor Green
    }
}
function fixCodeDefenderExe {

    do {
        $response = Read-Host "Do you want to remove the .exe exclusion from Windows Defender? (y/n/d=did_not_work)"
    } until ($response -in 'y', 'n', 'd')

    if ($response -eq 'y') {
        Write-Host "Removing .exe exclusion..." -ForegroundColor Green

        Remove-MpPreference -ExclusionExtension ".exe"

        Write-Host "Removal command completed." -ForegroundColor Green
    }
    elseif ($response -eq 'n') {
        Write-Host "Action canceled." -ForegroundColor Red
    }
    else {
        Write-Host "Windows Defender .exe exclusion setting did not work. Please investigate or set it manually." -ForegroundColor Yellow
    }
}
#Check if the Windows firewall service is running.
function Check_Firewall {

    Write-Host "`nChecking Windows Defender Firewall..." -ForegroundColor Cyan

    $feature = Get-WindowsFeature -Name Windows-Defender-Firewall -ErrorAction SilentlyContinue

    if ($feature -and $feature.Installed) {
        Write-Host "Windows Defender Firewall is installed." -ForegroundColor Green
    }
    elseif ($feature) {
        Write-Host "Windows Defender Firewall is not installed." -ForegroundColor Red
        fixCodeFirewall
        return
    }
    else {
        Write-Host "Could not check Windows Defender Firewall installation." -ForegroundColor Yellow
        return
    }

    $service = Get-Service -Name MpsSvc -ErrorAction SilentlyContinue

    if (-not $service) {
        Write-Host "Firewall service not found." -ForegroundColor Red
        return
    }

    if ($service.Status -ne "Running") {
        Write-Host "Firewall service is not running." -ForegroundColor Red
        fixCodeFirewall
        return
    }

    $profiles = Get-NetFirewallProfile

    if ($profiles.Enabled -contains $false) {
        Write-Host "Windows Firewall is not enabled for all profiles." -ForegroundColor Red
        fixCodeFirewall
    }
    else {
        Write-Host "Windows Firewall is enabled for all profiles." -ForegroundColor Green
    }
}
function fixCodeFirewall {

    do {
        $response = Read-Host "Do you want to enable/install Windows Defender Firewall? (y/n/d=did_not_work)"
    } until ($response -in 'y', 'n', 'd')

    if ($response -eq 'y') {

        Write-Host "Checking Windows Firewall installation..." -ForegroundColor Cyan

        $feature = Get-WindowsFeature -Name Windows-Defender-Firewall -ErrorAction SilentlyContinue

        if ($feature -and -not $feature.Installed) {
            Write-Host "Installing Windows Defender Firewall..." -ForegroundColor Green

            Install-WindowsFeature -Name Windows-Defender-Firewall

        }

        Write-Host "Starting Firewall service..." -ForegroundColor Green

        Set-Service -Name MpsSvc -StartupType Automatic
        Start-Service -Name MpsSvc

        Write-Host "Enabling Firewall for all profiles..." -ForegroundColor Green

        Set-NetFirewallProfile -Profile Domain,Public,Private -Enabled True

        Write-Host "Windows Defender Firewall enabled!" -ForegroundColor Green
    }
    elseif ($response -eq 'n') {
        Write-Host "Action canceled." -ForegroundColor Red
    }
    else {
        Write-Host "Firewall setting did not work. Please investigate or set it manually." -ForegroundColor Yellow
    }
}
