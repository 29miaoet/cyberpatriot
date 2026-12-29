- Confirm sudoers group

```bash
  sudo visudo
```

- Confirm wheel group

```bash
  sudo getent group wheel
```
 
- Secure cron permissions

```bash
  sudo vim /etc/cron.allow
  # Add only "root"
  sudo systemctl restart cron
```

- Find code files

```bash
  plocate *.py
  plocate *.js
  plocate *.cpp
  plocate *.c
  plocate *.php
```

- Find plain text password file

```bash
  sudo apt update
  sudo apt install ripgrep
  rg <ONE_OF_THE_PASSWORDS_FROM_README>
  rm <PATH>
```
