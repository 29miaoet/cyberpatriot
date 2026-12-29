# Linux

## Ubuntu & Mint & Debian

> Tip:
> If the image does not look for passwordless sudo,
> you can enable it with.
>
> ```bash
> sudo visudo
> # Add <username> ALL=(ALL) NOPASSWD: ALL
> ```
>
> This is a security risk, but if the image doesn't
> look for it, you can enable it to avoid typing in your
> password every time.

### Menu

- [Updates](#updates)
- [Admininistration](#administration)
- [Sysctl Configuration](#sysctl-configuration)
- [Users](#users)
- [Removal](#removal)

#### Updates

- Updates & full updates of system applications

  ```bash
  sudo apt update
  sudo apt upgrade
  ```
- Snap updates

  ```bash
  sudo snap refresh
  ```
- Apt sources not pinned to historical version

  ```bash
  sudo vim /etc/apt/sources.list
  ```

  Replace with clean configuration, for example, for Debian 12

  ```text
  deb https://deb.debian.org/debian bookworm main
  deb https://deb.debian.org/debian bookworm-updates main
  deb https://security.debian.org/debian-security bookworm-security main
  ```

  Upgrade normally after
- Automatic update enabling (Debian Only)

  ```bash
  sudo vim /etc/apt/apt.conf.d/20auto-upgrades
  # Add the following:
  # APT::Periodic::Update-Package-Lists "1";
  ```

_(Mint & Ubuntu Only)_

- Bulk Updates
  Update Manager → Edit → Upgrade to new version
- Auto refresh list of updates  
  Update Manager → Edit → Preferences → Options → Refresh list automatically
- Automatic update enable
  Update Manager → Edit → Preferences → Automation → Apply updates automatically
- APT configuration not corrupt
  Update Manager → Official Repositories → Restore the default settings

**NOTE:** After you have finished the above commands, run:

```bash
sudo apt update
sudo apt upgrade
sudo apt full-upgrade
```

#### Administration

- Root password locking

  ```bash
  sudo getent passwd root
  # Look for "x" in second field, or
  sudo passwd -S root
  sudo passwd -l root
  ```
- Minimum password lengths

  ```bash
  sudo vim /etc/pam.d/common-password
  # Find pam_unix.so/, append minlen=10
  ```
- Remember previous passwords

  ```bash
  sudo vim /etc/pam.d/common-password
  # Find pam_unix.so/, append remember=3
  ```
- Null password authentication issues

  ```bash
  sudo vim /etc/pam.d/common-auth
  # Remove nullok
  ```
- Uncomplicated firewall protection

  ```bash
  sudo ufw status
  sudo ufw enable
  # Install if not exists
  sudo apt install ufw
  ```
- Shadow file permissions

  ```bash
  ls -l /etc/shadow
  sudo chmod 600 /etc/shadow
  ```
- Grub configuration file permissions

  ```bash
  ls -l /boot/grub/grub.cfg
  sudo chmod 600  /boot/grub/grub.cfg
  ```
- SSH root login disable

  ```bash
  sudo vim /etc/ssh/sshd_config
  # Find PermitRootLogin yes → PermitRootLogin no
  ```

- Configure **FTP** server to force anonymous login (if applicable),
  this is a serious security risk otherwise, please check the README carefully:

  ```bash
  sudo vim /etc/vsftpd.conf
  ```

  ```text
  anonymous_enable=NO → YES
  local_enable=YES → NO
  local_umask=000 → 077
  anon_root=/var/ftp
  ```

- Decode a steghide message

  ```bash
  steghide extract -sf <IMAGE.jpg>
  ```

- Disable the guest account

  ```bash
  sudo vim /etc/lightdm/lightdm.conf
  ```

  ```text
  [Seat:*]
  allow-guest=false
  ```

- SSH does not permit blank passwords

  ```bash
  sudo vim /etc/ssh/sshd_config
  # PermitEmptyPasswords no
  ```

- Remove users with PID 0

  ```bash
  sudo awk -F: '($3 == 0) {print $1}' /etc/passwd
  ```

#### Sysctl Configuration

- Ipv4 TCP SYN cookies enabling

  ```bash
  sudo vim /etc/sysctl.conf

  # net.ipv4.tcp_syncookies=0 → 1
  sudo sysctl -p
  ```

- Adress space randomization enabling

  ```bash
  sudo vim /etc/sysctl.conf
  # kernel.randomize_va_space=0 → 2
  sudo sysctl -p
  ```

- Ipv4 forwarding enabling

  ```bash
  sudo vim /etc/sysctl.conf
  # net.ipv4.ip_forward=1 → 0
  # kernel.randomize_va_space = 2
  sudo sysctl -p
  ```
- Ipv4 time wait assasination protection enabled

  ```bash
  sudo sysctl -w net.ipv4.tcp_rfc1337=1
  sudo sysctl --system
  ```

#### Users

- See all users  
  _(Note: you have four options here, try all three if one of them turns up nothing.)_

  ```bash
  sudo getent group users
  ```

  ```bash
  sudo awk -F: '$3 >= 1000 && $3 != 65534 {print $1}' /etc/passwd
  ```

  You will need to be able to tell system users apart for the latter two

  ```bash
  sudo getent passwd | cut -d: -f1
  ```

  ```bash
  sudo getent shadow | cut -d: -f1
  ```
- See all admins

  ```bash
  sudo getent group sudo
  ```
- Add a user

  ```bash
  sudo adduser <USERNAME>
  ```
- Removal of unauthorized users

  ```bash
  getent group users
  sudo deluser <user>
  ```
- Removal of unauthorized administrators

  ```bash
  sudo gpasswd -d <user> sudo
  ```
- Make a user an administrator

  ```bash
  sudo usermod -aG sudo <user>
  ```
- Make a new group

  ```bash
  sudo addgroup developers
  ```
- Add a user to a group

  ```bash
  sudo usermod -aG <group> <user>
  # OR
  sudo gpasswd -a <user> <group>
  ```
- Removal of unauthorized users with sudo privileges

  ```bash
  sudo cat /etc/group
  vim /etc/group
  ```

- Change an insecure password

  ```bash
  sudo passwd <USER>
  ```
- User must change password at next login

  ```bash
  sudo passwd -e <USER>
  ```
- Disabling of passwordless sudo

  ```bash
  sudo visudo
  # Remove NOPASSWD
  ```
- Password aging rules

  ```bash
  sudo vim /etc/login.defs
  # PASS_MIN_DAYS 0 → 2
  ```
- User password aging rules

  ```bash
  sudo chage -M 90 <USER>
  sudo getent shadow <USER>
  ```

  > More useful, edit /etc/shadow directly

  ```bash
  sudo vim /etc/shadow
  ```

  ```vim
  " Select user passwords in visual mode
  " User passwords are normally marked with a hash, which looks
  " like a string of random characters.
  <NUM>j
  V<NUM>j
  :<RANGE>s/99999/90/g
  ```

- Configure a lockout policy
  Create configuration files in `/usr/share/pam-configs`
  - `/usr/share/pam-configs/faillock`

  ```yaml
  Name: Lockout on failed logins
  Default: no
  Priority: 0
  Auth-Type: Primary
  Auth:
    [default=die] pam_faillock.so authfail
  ```

  - `/usr/share/pam-configs/faillock_reset`

  ```yaml
  Name: Reset lockout on success
  Default: no
  Priority: 0
  Auth-Type: Additional
  Auth:
    required pam_faillock.so authsucc
  ```

  - `/usr/share/pam-configs/faillock_notify`

  ```yaml
  Name: Notify on account lockout
  Default: no
  Priority: 1024
  Auth-Type: Primary
  Auth:
  requisite pam_faillock.so preauth
  ```

  ```bash
  sudo pam-auth-update
  # Then select everything using <TAB> and <SPACE>
  ```

#### Removal

- Stripping any suspicious directories

  ```bash
  plocate -i --regexp '.*/[^/]*(Music|Game|Video)[^/]*$'
  sudo rm -r <DIR>
  ```
- Detection and removal of system backdoors

  ```bash
  ps aux
  # Find suspicious zod
  # Find path
  kill <PID>
  rm <PATH>
  vim /etc/crontab
  # Remove task
  ```
- Detection and removal of reverse shell scripts
- Detection and removal of malicious software
- Killing of suspicious processes

  ```bash
  ps aux | grep python
  ps aux | grep traditional
  ps aux | grep shell
  kill <PID>
  ```
- Termination of unexpected network protocals
- Kill dangerous cron jobs

  ```bash
  sudo vim /etc/crontab
  # Remove suspicious tasks
  ```

- Unauthorized mp3 file removal

  ```bash
  sudo plocate *.mp3
  ```
- Unauthorized ogg file removal

  ```bash
  sudo plocate *.ogg
  sudo rm -rf "Group or thing to remove"
  ```
- Unauthorized archive removal

  ```bash
  sudo plocate *.zip
  sudo rm "thing to remove"
  ```
- Unauthorized application removal

  ```bash
  sudo apt list --installed | grep -Eo 'ophcrack|wireshark|doona|xprobe|aisleriot|zangband'
  # Also check desktop, some executables may be installed directly there
  # Could also be in /usr/games, or similar, search thoroughly.
  sudo apt purge <...>
  ```

  ```bash
  dpkg -l # To list everything
  ```
- Removal of unauthorized services

  ```bash
  systemctl list-units | grep -Eo 'nginx|apache|apache2|ssh|vsftpd|mysql|postgres|squid|mariadb|haproxy|dovecot'
  sudo systemctl disable --now <...>
  sudo apt purge <...>
  ```

  ```bash
  systemctl list-unit-files --type=service # To show everything
  ```
- Remove of unauthorized .txt files

  ```bash
  locate "Filename.txt"
  ```
