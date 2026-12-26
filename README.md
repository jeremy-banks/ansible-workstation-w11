# Ansible Windows 11 Home Game Development Workstation
This repo exists to assist me in automating the installation, configuration, and security hardening of a Windows 11 Home install for gaming and game development using the IaC tool Ansible.

## Prerequisites

### Update BIOS
BIOS should ***always*** be updated when doing a new OS install. Download latest from website, copy to USB, reboot into BIOS, flash.
- https://rog.asus.com/us/motherboards/rog-strix/rog-strix-x670e-f-gaming-wifi-model/helpdesk_bios/

### Create USB Installer
- Download Rufus https://rufus.ie/en/
- Download latest Windows 11 ISO https://www.microsoft.com/en-us/software-download/windows11
- Create USB Installer with default settings

### Download LAN Drivers 
- Download LAN Drivers https://rog.asus.com/us/motherboards/rog-strix/rog-strix-x670e-f-gaming-wifi-model/helpdesk_download/
- Copy LAN Drivers to separate USB stick

## Install Windows 11 Home

### Install and Configure
- Install Windows 11 Home and activate it with key
- Click "I don't have internet" (internet access is configured at a later step)
- Create user and password with security questions
- Deny all privacy settings

### Configure LAN
- Install LAN Drivers previously downloaded

- Execute the following in Administrator Powershell
```
Set-NetConnectionProfile -NetworkCategory Private
Enable-PSRemoting -Force
Set-Item WSMan:\localhost\Service\Auth\Basic $true
Set-Item WSMan:\localhost\Service\AllowUnencrypted $true
```

## Run Ansible Playbook

### Localhost Config
I had to do this on Mac to get the connection to Windows working

```echo 'export OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES' >> ~/.zshrc```

Otherwise the system threw error ```[ERROR]: A worker was found in a dead state```

### Update hosts
Get the Windows workstation's private ip and update hosts file with it

### Execute Playbook
Now you're ready to execute your playbook! Replace WINUSER in the string below with the account you set up and execute.

```ansible-playbook w11.yml -vv -e "ansible_user=WINUSER"```

## Manual Settings
Ansible and PowerShell are indeed powerful tools for automation, but there are some limitations. Perhaps with more time these can be identified:

### Display
- Enable HDR
- Set Display Refresh Rate to 360
- Enable V-sync

### Configure Ubuntu WSL2
- Create initial user
- Symlink repos `ln -s /mnt/c/Users/WINUSER/Documents/repos ~/repos`
- Symlink .ssh
    - `rm -rf ~/.ssh`
    - `ln -s /mnt/c/Users/WINUSER/Documents/.ssh ~/.ssh`
- Install Git `sudo apt update && sudo apt install git`
- Configure Git
    - `git config --global user.name "Jeremy Banks"`
    - `git config --global user.email "jeremybankstech@gmail.com"`
    - `git config --global init.defaultBranch main`
- Add GitHub API key to for git to Ubuntu WSL
- Clone repos
