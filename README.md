### Ansible Windows 11 Home Game Development Workstation
This repo exists to assist me in automating the installation, configuration, and security hardening of a Windows 11 Home install for gaming and game development. It is part of a series of repos of mine featuring Infrastrucutre-as-Code tools, here using Ansible.

#### Features

- This repo is organized per [documented best practices](https://ansible-doc.readthedocs.io/en/latest/rst/playbooks_best_practices.html) for Ansible

- Fully update Windows including supporting multiple reboots

- Disables useless Windows bloatware features like Spotlight, Copilot, Edge browser, OneDrive, Widgets, Consumer Features, and much more

- Sets up Software Development Lifecycle environment, including installing productivity software, and a new SSH keypair for interacting with GitHub

- Automatic blocking of social media and tracking sites via Windows hosts file

- Enables dark theme and other UI settings including preferred wallpaper

#### Usage

1. Two USB drives are required, USB1 to hold the OS installation and USB2 to hold extra software.

1. Download [Windows 11 ISO](https://www.microsoft.com/en-us/software-download/windows11) and use [Rufus](https://rufus.ie/en/) to create the OS installer on USB1.

1. Download [ASUS X670E-F LAN Driver](https://rog.asus.com/us/motherboards/rog-strix/rog-strix-x670e-f-gaming-wifi-model/helpdesk_download/) and copy to USB2.

1. Download [Nvidia GeForce driver](https://www.nvidia.com/en-us/drivers/details/288950/) and copy to USB2.

1. Download [MSI MAG 271QPX QD-OLED](https://www.msi.com/Monitor/MAG-271QPX-QD-OLED/support) driver and firmware update tool and copy to USB2
   1. Use the Firmware Update Tool immediately to install any available firmware updates.

1. Download [Brave browser installer](https://brave.com/download/) and copy to USB2.

1. Download [ASUS X670E-F BIOS](https://rog.asus.com/us/motherboards/rog-strix/rog-strix-x670e-f-gaming-wifi-model/helpdesk_bios/) and extract archive to USB2
   1. Reboot into BIOS and flash.

1. Install Windows 11 Home.
    1. Boot from USB1, install Windows 11 and activate it with key.
    1. Click "I don't have internet" when prompted.
    1. Create use and password with security questions.
    1. Deny all privacy settings.

1. Install Geforce Driver and Brave browser from USB2.

1. Install ASUS X670E-F LAN driver from USB2.

    1. Execute the following in Administrator Powershell:
    ```
    Set-NetConnectionProfile -NetworkCategory Private
    Enable-PSRemoting -Force
    Set-Item WSMan:\localhost\Service\Auth\Basic $true
    Set-Item WSMan:\localhost\Service\AllowUnencrypted $true
    ```

1. Execute the Ansible Playbook.
    1. This playbook has been tested enough that it should only need to be run once and should not throw any errors, however it is possible for Windows Update to start after LAN is working if the Ansible playbook is not executed immediately which may cause unavoidable issues.
    1. Run this from terminal on Mac to get the connection to Windows working: `echo 'export OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES' >> ~/.zshrc`, otherwise the system throws error `[ERROR]: A worker was found in a dead state`.
    1. Get the Windows workstation's private ip and update hosts file with it.
    1. Now execute the playbook, replacing WINUSER with the Windows account created earlier: `ansible-playbook w11.yml -vv -e "ansible_user=WINUSER"`.
    1. Ansible outputs include a new SSH pub key, upload this to GitHub for repo cloning in later steps.

1. Install MSI MAG 271QPX QD-OLED driver from USB2.

1. Configure Nvidia GeForce NVApp.
    - Enable HDR
    - Set Display Refresh Rate and Max FPS to 360
    - Force V-sync
    - Enable GSync

1. Configure Ubuntu WSL2.
    1. Create initial user.
    1. Create symlinks, replacing WINUSER with Windows user created earlier:
    ```
    rm -rf ~/.ssh
    ln -s /mnt/c/Users/WINUSER/Documents/.ssh ~/.ssh
    ln -s /mnt/c/Users/WINUSER/Documents/repos ~/repos
    ```
    1. Install and configure Git:
    ```
    sudo apt update && sudo apt install git
    git config --global user.name "Jeremy Banks"
    git config --global user.email "jeremybankstech@gmail.com"
    git config --global init.defaultBranch main
    ```
    1. Clone desired git repositories into `~/repos`.
