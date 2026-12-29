#!/bin/bash


# Set opening configuration

RED=$'\033[41m'
GREEN=$'\033[42m'
YELLOW=$'\033[43m'
BLUE=$'\033[44m'
RESET=$'\033[0m'

echo_color() {
    local color="$1"
    shift
    local message="$*"
    echo -e "${color}${message}${RESET}" >> report.log
    #echo -e "${color}${message}${RESET}"
}


set -u
IFS=$'\n\t'

# styling
VERSION="12.0"
DRYRUN=0

section() {
  echo -e "\n${BLUE}========== $1 ==========${RESET}"
}

PROGRESS_TOTAL=0
PROGRESS_CURRENT=0
PROGRESS_WIDTH=29


draw_progress() {

  if (( PROGRESS_TOTAL == 0 )); then
    printf "\r[....................] 0/0" >&2
    return
  fi

  local filled=$(( PROGRESS_CURRENT * PROGRESS_WIDTH / PROGRESS_TOTAL ))
  local empty=$(( PROGRESS_WIDTH - filled ))

  printf "\r[" >&2
  printf "%0.s#" $(seq 1 "$filled") >&2
  printf "%0.s." $(seq 1 "$empty") >&2
  printf "] %d/%d" "$PROGRESS_CURRENT" "$PROGRESS_TOTAL" >&2

}

progress_start() {
  
  if [[ -z "${1:-}" ]]; then
     echo "progress_start: missing total count" >&2
     return 1
  fi
 
  PROGRESS_TOTAL="$1"
  PROGRESS_CURRENT=0
  #draw_progress
}

progress_end() {
  echo -ne "\033[8D \033[1D#"
  echo
}


log_ok()   {
  draw_progress
  ((PROGRESS_CURRENT++))
  echo_color "$GREEN"  "[ OK ] $*"
}
  
log_warn() {
  draw_progress
  ((PROGRESS_CURRENT++))
  echo_color "$YELLOW" "[WARN] $*"
}
  
log_err()  {
  draw_progress
  ((PROGRESS_CURRENT++))
  echo_color "$RED"    "[RISK] $*"
}
  
log_info() {
  echo_color "$BLUE"   "[INFO] $*"
}

confirm() {
  read -rp "$1 [y/N]: " reply
  [[ "$reply" =~ ^[Yy]$ ]]
}

pause() {
  read -rp "Press ENTER to continue..."
}

run() {
  if (( DRYRUN )); then
    log_warn "[DRY-RUN] $*"
  else
    eval "$@"
  fi
}


# =================== END STYLE FINISHES ===================


# Provides the info block for the user, uses less to view by default.
info() {

	touch ~/Desktop/info.txt 2> /dev/null
	cat <<-EOF > ~/Desktop/info.txt

    # Documentation
	
	When you are done reading, please exit with "q".

    **[WARNING!]**
    Please read the README thoroughly before making any changes.
	
	The issus below are covered by this auditor:
	
	- Updates & full updates of system applications
	- Root password locking
	- Minimum password lengths
	- Null password authentication issues
	- Uncomplicated firewall protection
	- Shadow file permissions
	- Grub configuration file permissions
	- SSH root login disable
	- Unauthorized mp3 file removal
	- Unauthorized ogg file removal
	- Unauthorized application removal
	- Automatic update enable*
	- Remember previous passwords
	- Ipv4 TCP SYN cookies definition
	- Adress space randomization definition
	- Ipv4 forwarding definition
	- Default file permissions
	- Removal of unauthorized users
	- Removal of unauthorized administrators
	- Removal of unauthorized users with sudo privileges
	- Removal of unauthorized services
	- Disabling of passwordless sudo
	- Password aging rules
	- User password aging rules
	- Stripping any suspicious directories
	- Stripping files in user Music directories
	
	The issues below are automatically repaired by this auditor:
	
	- Password aging rules
	- User password aging rules
	- Stripping any suspicious directories
	- Stripping files in user Music directories
	
	The issues below are NOT covered by this auditor:
	
	Answering of Forensics questions
	- Detection and removal of system backdoors
	- Detection and removal of reverse shell scripts
	- Detection and removal of malicious software
	- Manipulation of hidden files
	- Specific tasks specified by the readme file
	- Other advanced system issues
	
	EOF

	less ~/Desktop/info.txt


}

# Scans the system for simple security vulnerabilities.


scan() {

    num_risks=0
    declare -A risks=(
      ["apt_update"]=0
      ["snap_update"]=0
      ["root_password"]=0
      ["minlen"]=0
      ["nullok"]=0
      ["ufw"]=0
      ["shadow_permissions"]=0
      ["grubperm"]=0
      ["rtlogin"]=0
      ["mp3"]=0
      ["appy"]=0
      ["auto_upgrade"]=0
      ["faillock"]=0
      ["faillock_notify"]=0
      ["faillock_reset"]=0
      ["common_auth"]=0
      ["ogg"]=0
      ["remember"]=0
      ["ipv4_tcp"]=0
      ["adrando"]=0
      ["ipv4_forward"]=0
      ["umsk"]=0
  )

  echo -e "$YELLOW""Scanning system, this may take a while...${RESET}"
  echo
  if apt list --upgradable 2>> errors.log | grep -q upgradable; then
    log_err "Apt updates are available."
    ((num_risks++))
    risks["apt_update"]=1
  else
    log_ok "Apt updates are installed."
  fi
  
  if [[ -z $(snap refresh --list 2>> errors.log) ]]; then
    log_ok "Snap updates are installed."
  else
    log_err "Snap updates are available."
    ((num_risks++))
    risks["snap_update"]=1
  fi

  if sudo passwd -S root | grep -q "NP"; then
    log_err "Root password is insecure."
    ((num_risks++))
    risks["root_password"]=1
  elif [ -z "$(sudo getent passwd root | cut -d: -f 2)" ]; then
    log_err "Root password is blank."
    ((num_risks++))
    risks["root_password"]=1
  else
	log_ok "Root password is filled."
  fi
  


  if ! grep -q 'minlen=' /etc/pam.d/common-password; then
    log_err "There is no minimum password length."
    ((num_risks++))
    risks["minlen"]=1
  else
    minlen_val=$(grep -oP '(?<=minlen=)\d+' /etc/pam.d/common-password | head -1)
    log_ok "Minimum password length is $minlen_val"
	
	#Might add more here
  fi


  if ! grep -q 'remember=' /etc/pam.d/common-password; then
    log_err "Previous passwords are not remembered."
    ((num_risks++))
    risks["remember"]=1
  else
    remember_val=$(grep -oP '(?<=remember=)\d+' /etc/pam.d/common-password | head -1)
    log_ok "Last $remember_val passwords are remembered."
  fi


  if grep -Eq 'pam_unix\.so.*nullok' /etc/pam.d/common-auth; then
    log_err "Null passwords authenticate."
    ((num_risks++))
    risks["nullok"]=1
  else
    log_ok "Null passwords do not authenticate."
  fi

  if sudo ufw status | grep -q "Status: inactive"; then
    log_err "Firewall is inactive."
    ((num_risks++))
    risks["ufw"]=1
  else
    log_ok "Firewall is active."
  fi

  perm=$(stat -c "%a" /etc/shadow)
  if [[ "$perm" != "640" && "$perm" != "600" ]]; then
    log_err "Insecure permissions on shadow file."
    ((num_risks++))
    risks["shadow_permissions"]=1
  else
    log_ok "Permissions on shadow file are secure."
	
  fi
  
  germ=$(stat -c "%a" /boot/grub/grub.cfg)
  if [[ -z $(locate /boot/grub/grub.cfg) ]]; then 
    log_warn "Grub configuration file is missing, skipping grub permission check."
  elif [[ "$germ" != "600" ]]; then
    log_err "Insecure permissions on grub configuration file."
    ((num_risks++))
    risks["grubperm"]=1
  else
    log_ok "Permissions on grub configuration file is secure."

  fi

  if [[ -f /etc/ssh/sshd_config ]]; then
    if grep -Eq '^\s*PermitRootLogin\s+yes' /etc/ssh/sshd_config; then
      log_err "Root login is enabled."
      ((num_risks++))
      risks["rtlogin"]=1
    elif ! grep -Eq '^\s*PermitRootLogin\s+no' /etc/ssh/sshd_config; then
      log_err "Root login is not defined."
      ((num_risks++))
      risks["rtlogin"]=1
    else
      log_ok "Root login is not permitted."
    fi
  else
    log_warn "SSH config missing; skipping root login check."
  fi

  if sudo locate '*.mp3' 2>> errors.log | grep -q .; then
    log_warn "Unauthorized mp3 files may exist on this computer."
    ((num_risks++))
    risks["mp3"]=1
  else
    log_ok "No unauthorized mp3 files on this computer."
  fi

  if sudo locate '*.ogg' 2>> errors.log | grep -q .; then
    log_warn "Unauthorized ogg files may exist on this computer."
    ((num_risks++))
    risks["ogg"]=1
  else
    log_ok "No unauthorized ogg files on this computer."
  fi

  
  if [[ -z $(apt list --installed 2>/dev/null | grep -Eo 'ophcrack|wireshark|doona|xprobe|aisleriot|zangband') ]]; then
	log_ok "No unauthorized applications on this computer."
  else
	log_warn "Unauthorized applications may exist on this computer."
    ((num_risks++))
    risks["appy"]=1
  fi

  conf="/etc/apt/apt.conf.d/20auto-upgrades"
  update_lists=$(grep -Po '(?<=Update-Package-Lists ")[01]' "$conf" 2>>errors.log)
  unattended=$(grep -Po '(?<=Unattended-Upgrade ")[01]' "$conf" 2>>errors.log)

  if [[ "$update_lists" != "1" || "$unattended" != "1" ]]; then
    log_err "Automatic updates not enabled."
    ((num_risks++))
    risks["auto_upgrade"]=1
  else
    log_ok "Automatic updates are enabled."
  fi
  
  if [[ -f /etc/sysctl.conf ]]; then
    if sudo grep -Eq '^\s*net.ipv4.tcp_syncookies=0' /etc/sysctl.conf; then
      log_err "IPv4 TCP SYN cookies are not enabled."
      ((num_risks++))
      risks["ipv4_tcp"]=1
    elif ! sudo grep -Eq '^\s*net.ipv4.tcp_syncookies=1' /etc/sysctl.conf; then
      log_err "IPv4 TCP SYN cookies are not defined."
      ((num_risks++))
      risks["ipv4_tcp"]=1
    else
     log_ok "IPv4 TCP SYN cookies are enabled."
    fi
  else
    log_warn "sysctl.conf missing; skipping ipv4 cookie check."
  fi
  
  if [[ -f /etc/sysctl.conf ]]; then
    if sudo grep -Eq '^\s*kernel.randomize_va_space=0' /etc/sysctl.conf; then
      log_err "Adress space layout randomization is not enabled."
      ((num_risks++))
      risks["adrando"]=1
    elif ! sudo grep -Eq '^\s*kernel.randomize_va_space=2' /etc/sysctl.conf; then
      log_err "Adress space layout randomization is not defined."
      ((num_risks++))
      risks["adrando"]=1
    else
      log_ok "Adress space layout randomization is enabled."
    fi
  else
    log_warn "sysctl.conf missing; skipping ipv4 address randomization check."
  fi

  if [[ -f /etc/sysctl.conf ]]; then
    if sudo grep -Eq '^\s*net.ipv4.ip_forward=1' /etc/sysctl.conf; then
      log_err "IPv4 forwarding is enabled."
      ((num_risks++))
      risks["ipv4_forward"]=1
    elif ! sudo grep -Eq '^\s*net.ipv4.ip_forward=0' /etc/sysctl.conf; then
      log_err "IPv4 forwarding is not defined."
      ((num_risks++))
      risks["ipv4_forward"]=1
    else
      log_ok "IPv4 forwarding is not enabled."
    fi
  else
    log_warn "sysctl.conf missing; skipping ipv4 forwarding check."
  fi
  
  if [[ $(umask) != 0027 && $(umask) != 0077 ]]; then
    log_err "File default permissions are not secure."
	((num_risks++))
	risks["umsk"]=1
  else
    log_ok "File default permissions are secure."
  fi
 
}

#STOPPED HERE
# Please keep the commented codes in this section as a safe backup.
# Searches for unauthorized users and admins and removes them.
# It may flag system admin accounts as unauthorized.

userscan() {

  risks["unauthu"]=0
  risks["unautha"]=0
  risks["unauths"]=0

  #Get all human users (UID 1000–60000), ignore system users
  unauthorized_users=$(awk -F: '$3 >= 1000 && $3 < 60000 {print $1}' /etc/passwd | grep -Fxv -f authorized_users.txt)
  unauthorized_admins=$(getent group adm | cut -d: -f4 | tr ',' '\n' | grep -Fxv -f authorized_admins.txt)
  mapfile -t unauthorized_admins < <(
  getent group adm sudo \
  | cut -d: -f4 \
  | tr ',' '\n' \
  | grep -v '^$' \
  | sort -u \
  | grep -Fxv -f authorized_admins.txt
  )

  mapfile -t unauthorized_sudoers < <(
  getent group sudo \
  | cut -d: -f4 \
  | tr ',' '\n' \
  | grep -v '^$' \
  | sort -u \
  | grep -Fxv -f authorized_admins.txt
  )

  if [[ -n "$unauthorized_users" ]]; then
      log_err "Unauthorized users detected!\n$unauthorized_users"
      risks["unauthu"]=1
  else
      log_ok "No unauthorized users detected."
  fi


  if (( ${#unauthorized_admins[@]} > 0 )); then
    log_err "Unauthorized administrators detected!"
    risks["unautha"]=1
    for admin in "${unauthorized_admins[@]}"; do
        echo_color "$RED" "$admin"
    done
  else
    log_ok "No unauthorized administrators detected."
  fi

  #[[ -n "${unauthorized_sudoers[@]}" ]]  && log_err $'Unauthorized sudoers detected!\n'"${unauthorized_sudoers[@]}" && unauths=1 || log_ok "No unauthorized sudoers detected."
  if (( ${#unauthorized_sudoers[@]} > 0 )); then
    log_err $'Unauthorized sudoers detected!\n'"${unauthorized_sudoers[*]}"
    risks["unauths"]=1
  else
    log_ok "No unauthorized sudoers detected."
  fi

  
}

adv_scan() {

  risks["pswdls"]=0
  risks["services"]=0
  risks["uservice"]=0
  risks["pass_age"]=0

  risks["services"]=$(systemctl list-units --type=service --state=running |
      grep -Eo 'nginx|apache|apache2|ssh|vsftpd|mysql|postgres|squid|mariadb|haproxy|dovecot|wireshark|aisleriot|sol')
  if [[ $(( risks["services"] )) -eq 0 ]] ; then 
    log_ok "No suspicious services are running."
  else
    log_warn "Some suspicious services may be running."
    ((num_risks++))
    risks["uservice"]=1
  fi


  if [[ -z $(sudo grep -R "NOPASSWD" /etc/sudoers.d 2>> errors.log | grep -v '^#') ]]; then
    risks["pswdls"]=1
    ((num_risks++))
	log_err "Passwordless sudo is enabled."
  else
    log_ok "Passwordless sudo not enabled."
  fi

  if grep -Eq '^[[:space:]]*PASS_MAX_DAYS[[:space:]]+90' /etc/login.defs \
   && grep -Eq '^[[:space:]]*PASS_MIN_DAYS[[:space:]]+1' /etc/login.defs \
   && grep -Eq '^[[:space:]]*PASS_WARN_AGE[[:space:]]+14' /etc/login.defs
  then
    log_ok "Password aging rules are secure."
  else
    log_err "Password aging rules are not secure."
	((num_risks++))
	risks["pass_age"]=1
  fi
  
  log_info "${#myDict[@]} insecurities scanned, $num_risks risks detected."
}

# Fixes common security risks, tested.

fix() {
  echo "Installing updates, this may take a while, please keep the terminal open."
  if [[ $(( risks["aptupdt"] )) -eq 1 ]]; then
      sudo apt upgrade -y
      sudo apt full-upgrade -y
      sudo apt autoremove -y
      sudo apt clean
      sudo apt upgrade -y
      echo "Apt updates are installed."
  fi
  if [[ $(( risks["snapupdt"] )) -eq 1 ]]; then
      sudo snap refresh
      echo "Snap updates are installed."
  fi
  if [[ $(( risks["shadow"] )) -eq 1 ]]; then
      sudo passwd -l root 
  fi
  if [[ $(( risks["minlen"] )) -eq 1 ]]; then
      sudo sed -i 's/pam_unix.so/& minlen=10/' /etc/pam.d/common-password 
  fi
  if [[ $(( risks["remember"] )) -eq 1 ]]; then
      sudo sed -i 's/pam_unix.so/& remember=3/' /etc/pam.d/common-password
  fi
  if [[ $(( risks["nullok"] )) -eq 1 ]]; then
      sudo sed -i 's/nullok//' /etc/pam.d/common-auth 
  fi
  if [[ $(( risks["ufw"] )) -eq 1 ]]; then
      sudo ufw enable 
  fi
  if [[ $(( risks["shadowperm"] )) -eq 1 ]]; then
      sudo chmod 640 /etc/shadow
  fi
  if [[ $(( risks["grubperm"] )) -eq 1 ]]; then
      sudo chmod 600 /etc/boot/grub/grub.cfg
  fi
  if [[ $(( risks["rtlogin"] )) -eq 1 ]]; then
      sudo sed -i 's/PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config 
  fi
  if [[ $(( risks["ipv4_tcp"] )) -eq 1 ]]; then
      sudo sed -i 's/net.ipv4.tcp_syncookies=.*/net.ipv4.tcp_syncookies=1/' /etc/sysctl.conf
      sudo sysctl -p
  fi
  if [[ $(( risks["adrando"] )) -eq 1 ]]; then
      sudo sed -i 's/kernel.randomize_va_space=.*/kernel.randomize_va_space=2/' /etc/sysctl.conf
      sudo sysctl -p
  fi
  if [[ $(( risks["ipv4_forward"] )) -eq 1 ]]; then
      sudo sed -i 's/net.ipv4.ip_forward=.*/net.ipv4.ip_forward=0/' /etc/sysctl.conf
      sudo sysctl -p
  fi
  if [[ $(( risks["umsk"] )) -eq 1 ]]; then
      umask 27
  fi
  if [[ $(( risks["pass_age"] )) -eq 1 ]]; then
      sudo sed -i 's/^PASS_MAX_DAYS.*/PASS_MAX_DAYS   90/' /etc/login.defs
      sudo sed -i 's/^PASS_MIN_DAYS.*/PASS_MIN_DAYS   1/' /etc/login.defs
      sudo sed -i  's/^PASS_WARN_AGE.*/PASS_WARN_AGE   14/' /etc/login.defs
  fi

	
  if [ $(( risks["auto_upgrade"] )) -eq 1 ]; then
    sudo apt install -y unattended-upgrades
	sudo debconf-set-selections <<<  'unattended-upgrades unattended-upgrades/enable_auto_updates boolean true'
  fi
  
  if [ $(( risks["unauthu"] )) -eq 1 ]; then
    mapfile -t userr <<< "$unauthorized_users"

    for user in "${userr[@]}"; do
        echo "delete user $user [y/n]?"
		read ANSWER
		if [ "$ANSWER" = "y" ]; then
		  sudo deluser "$user"
                  echo "Removed user $user"
		else
		  echo "Remove user cancelled."
		fi
    done
	
  fi
 
  if [ $(( risks["unautha"] )) -eq 1 ]; then
    mapfile -t usera <<< "$unauthorized_admins"

    for adm in "${usera[@]}"; do
        echo "change administrator $adm to regular user? [y/n]?"
		read ANSWER
		if [ "$ANSWER" = "y" ]; then
		  sudo delgroup "$adm" adm
		  sudo delgroup "$adm" sudo
                  echo "$adm is no longer administrator."
		else
		  echo "Change administrator cancelled."
		fi
    done
	
  fi 
  
  
  if [ $(( risks["unauths"] )) -eq 1 ]; then
    mapfile -t users <<< "$unauthorized_sudoers"

    for sud in "${users[@]}"; do
        echo "change sudoer $sud to regular user? [y/n]?"
		read ANSWER
		if [ "$ANSWER" = "y" ]; then
		  sudo delgroup "$sud" sudo
                  echo "$sud is no longer sudoer."
		else
		  echo "Change sudoer cancelled."
		fi
    done
	
  fi 

  
  if [ $(( risks["pswdls"] )) -eq 1 ]; then
    # Remove all NOPASSWD entries in /etc/sudoers.d
    sudo grep -R "NOPASSWD" /etc/sudoers.d 2>> errors.log \
        | cut -d: -f1 \
        | sort -u \
        | xargs -r sudo rm

    # Test if passwordless sudo still works
	sudo find /etc/sudoers.d -type f -exec sed -i '/NOPASSWD/d' {} +
	# Validate sudoers syntax
	sudo visudo -c
  fi

  
  
  
  
  if [ $(( risks["mp3"] )) -eq 1 ]; then 
    mapfile -t mp3s <<< "$(locate '*.mp3' 2>/dev/null)"

    for unauth_mp3 in "${mp3s[@]}"; do
        echo "Delete unauthorized mp3 file $unauth_mp3? [y/n]?"
		read ANSWER
		if [ "$ANSWER" = "y" ]; then
		  sudo rm -v "$unauth_mp3"
          echo "$unauth_mp3 deleted."
		else
		  echo "$unauth_mp3 not deleted."
		fi
    done
  fi
  
  
  if [ $(( risks["ogg"] )) -eq 1 ]; then 
    mapfile -t oggs <<< "$(locate '*.ogg' 2>/dev/null)"

    for unauth_ogg in "${oggs[@]}"; do
        echo "Delete unauthorized ogg file $unauth_ogg? [y/n]?"
		read ANSWER
		if [ "$ANSWER" = "y" ]; then
		  sudo rm -v "$unauth_ogg"
          echo "$unauth_ogg deleted."
		else
		  echo "$unauth_ogg not deleted."
		fi
    done
  fi
  
    
  
  if [ $(( risks["appy"] )) -eq 1 ]; then 
    mapfile -t appy <<< "$(apt list --installed 2>/dev/null | grep -Eo 'ophcrack|wireshark|doona|xprobe|aisleriot' )"

    for unauth_app in "${appy[@]}"; do
        echo "Uninstall suspicious application $unauth_app? [y/n]?"
        read ANSWER
	if [ "$ANSWER" = "y" ]; then
	  sudo apt purge -y "$unauth_app"
	  sudo apt autoremove -y
          echo "$unauth_app uninstalled."
        else
          echo "$unauth_app not uninstalled."
	fi
    done
  fi


  if [ $(( risks["uservice"] )) -eq 1 ]; then 
    mapfile -t serve <<< "$services"

    for unauth_serve in "${serve[@]}"; do
        echo "Kill suspicious service $unauth_serve? [y/n]?"
        read ANSWER
     if [ "$ANSWER" = "y" ]; then
        sudo systemctl disable --now $unauth_serve
        echo "$unauth_serve killed."
     else
        echo "$unauth_serve not killed."
     fi
    done

  fi
  
  for u in $(awk -F: '$3 >= 1000 {print $1}' /etc/passwd); do
    sudo chage --maxdays 90 "$u" > /dev/null
  done
  
  for u in $(awk -F: '$3 < 1000 {print $1}' /etc/passwd); do
    sudo usermod -s /usr/sbin/nologin "$u" > /dev/null
  done
  
  
  echo "Strip suspicious directories?"
  pause
  sudo rm -r /usr/games 2> /dev/null
  sudo rm -rf /home/*/Music/* 2>/dev/null
  sudo rm -rf /home/*/games/* 2>/dev/null

}

sysreport() {
  awk '!seen[$0]++' report.log > report.tmp && mv report.tmp report.log
  awk '!seen[$0]++' errors.log > errors.tmp && mv errors.tmp errors.log 
  sed -i '/^[[:space:]]*$/d' errors.log
  echo
  echo "System Reports:"
  echo
  cat report.log
  echo
  echo "Errors encountered:"
  echo
  cat errors.log
  echo
}

# Newly added program menu.

menu() {
  echo -e "${BLUE}====Cyberpatriot Audit and Defense Utility====${RESET}"
  echo
  echo "Look for security issues.               --(1)"
  echo "Look for and repair security issues.    --(2)"
  echo "View more information.                  --(3)"
  echo "Quit the program.                       --(4)"
  echo
  echo -n "select an option to continue: "
  read RESPONSE
  echo
} 


#Actual file run

control=0
while [[ $control != 1 ]]; do
	echo
	menu
	if [[ $RESPONSE -eq 1 ]]; then 
		mkdir ~/Desktop/audits_and_reports
		mv ~/Desktop/info.txt ~/Desktop/audits_and_reports/info.txt 2>/dev/null
		cd ~/Desktop/audits_and_reports && touch report.log errors.log
		progress_start 25
		scan
		adv_scan
		progress_end
		sysreport
		control=1
		cd ..
		rm -r audits_and_reports
	fi
	[[ $RESPONSE -eq 3 ]] && info
	[[ $RESPONSE -eq 4 ]] && control=1


  if [[ $RESPONSE -eq 2 ]]; then 
	mkdir -p ~/Desktop/audits_and_reports
	cd ~/Desktop/audits_and_reports || exit 1
	: > report.log
	: > errors.log
	: > authorized_admins.txt
	: > authorized_users.txt
	mv ~/Desktop/info.txt ~/Desktop/audits_and_reports/info.txt 2>/dev/null
	echo 'A new directory, audits_and_reports, has been created.'
	echo 'Please fill in the authorized users and admins files with the relevant information.'
	echo 'When you are done, please reply "c" to continue.'
	read ANSWERC

	[[ "$ANSWERC" != "c" ]] && exit 1

	sudo -v || exit 1
	progress_start 28
	scan
	adv_scan
	userscan
	progress_end
	sysreport

	echo "Do you want to repair all errors? [y/n]"
	read ANSWERX
	if [[ "$ANSWERX" == "y" ]]; then
		fix
		truncate -s 0 report.log
		truncate -s 0 error.log
		scan
		adv_scan
		userscan
		sysreport
		echo "$risks risks fixed."
	fi
	

	# Comment these 2 lines to keep the created directory.
	#============================================#
	cd ..
	sudo rm -r audits_and_reports
	#============================================#
	control=1
	
  fi
done

