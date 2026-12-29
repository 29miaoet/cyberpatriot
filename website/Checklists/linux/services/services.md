### Secure Apache2

- Hide directory listing

```bash
  sudo vim /etc/apache2/conf-available/security.conf
  # Set
  # ServerTokens Prod
  # ServerSignature Off
```

```bash
  sudo vim /etc/apache2/apache2.conf
```

Edit

```
<Directory />
    AllowOverride None
    Require all denied
</Directory>

<Directory /var/www/html>
  Options -Indexes
</Directory>
```

```bash
  sudo apache2ctl configtest
  sudo systemctl reload apache2
  sudo systemctl status apache2
```

### Secure OpenSSH

Reference configuration

```bash
sudo vim /etc/ssh/sshd_config
```

```
# Network
Port 22

# Authentication
PermitRootLogin no
StrictModes yes
MaxAuthTries 3
PubkeyAuthentication yes
PermitEmptyPasswords no
KbdInteractiveAuthentication no

# Session security
AllowAgentForwarding no
AllowTcpForwarding no
X11Forwarding no
Compression no
MaxSessions 2

# Logging
SyslogFacility AUTH
LogLevel VERBOSE

# Connection management
ClientAliveInterval 300
ClientAliveCountMax 2

# PAM
UsePAM yes

# SFTP
Subsystem sftp /usr/lib/openssh/sftp-server
```

```bash
sudo sshd -t
sudo systemctl reload ssh
```

### Secure LightDM

```bash
sudo vim /etc/lightdm/lightdm.conf
```

```
[Seat:*]
allow-guest=false
```

### Secure APT

```bash
sudo vim /etc/apt/sources.list
```

- Ubuntu

```
# Ubuntu official repositories
deb https://archive.ubuntu.com/ubuntu noble main restricted universe multiverse
deb https://archive.ubuntu.com/ubuntu noble-updates main restricted universe multiverse
deb https://archive.ubuntu.com/ubuntu noble-backports main restricted universe multiverse

# Ubuntu security updates
deb https://security.ubuntu.com/ubuntu noble-security main restricted universe multiverse
```

- Debian

```
# Debian official repositories
deb https://deb.debian.org/debian bookworm main contrib non-free non-free-firmware
deb https://deb.debian.org/debian bookworm-updates main contrib non-free non-free-firmware

# Debian security updates
deb https://security.debian.org/debian-security bookworm-security main contrib non-free non-free-firmware
```

- Mint

```
# Linux Mint official repositories
deb http://packages.linuxmint.com virginia main upstream import backport

# Ubuntu 22.04 (Jammy) base repositories
deb https://archive.ubuntu.com/ubuntu jammy main restricted universe multiverse
deb https://archive.ubuntu.com/ubuntu jammy-updates main restricted universe multiverse
deb https://archive.ubuntu.com/ubuntu jammy-backports main restricted universe multiverse

# Ubuntu security updates
deb https://security.ubuntu.com/ubuntu jammy-security main restricted universe multiverse
```

### Secure VSFTPD

Please check README

```bash
sudo vim /etc/vsftpd.conf
```

```
# Listening configuration
listen=NO
listen_ipv6=YES

# Authentication
anonymous_enable=NO
local_enable=YES
userlist_enable=YES
userlist_deny=NO
userlist_file=/etc/vsftpd.user_list

# File permissions
write_enable=NO
local_umask=077

# User restrictions
chroot_local_user=YES

# Logging
xferlog_enable=YES
use_localtime=YES

# Passive FTP connections
pasv_enable=YES
pasv_min_port=40000
pasv_max_port=40100

# TLS encryption
ssl_enable=YES
force_local_logins_ssl=YES
force_local_data_ssl=YES

ssl_sslv2=NO
ssl_sslv3=NO
ssl_tlsv1=NO
ssl_tlsv1_1=NO
ssl_tlsv1_2=YES

rsa_cert_file=/etc/ssl/certs/ssl-cert-snakeoil.pem
rsa_private_key_file=/etc/ssl/private/ssl-cert-snakeoil.key

# System configuration
pam_service_name=vsftpd
secure_chroot_dir=/var/run/vsftpd/empty
```

```bash
sudo systemctl reload vsftpd
```
