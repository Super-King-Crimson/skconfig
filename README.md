# Introduction
- Hey there! These are my dotfiles :)
    - second iteration because i accidentally leaked my personal email on the other one :skull:
- I've actually gone to special lengths to make my config easy to understand, beginner friendly, and quick to setup on a new device.
- This guide assumes you are using ***Debian***, but most stuff should work for all Linux distributions.

## Features
- A [neovim](https://neovim.io/) config to emulate an IDE with intuitive controls
- Sensible [tmux](https://github.com/tmux/tmux/wiki) binds
- A [kitty](https://sw.kovidgoyal.net/kitty/) config on top of it for terminal hyperplexing
- Compatibility with [Windows Subsystem for Linux](https://learn.microsoft.com/en-us/windows/wsl/about)
- Tons of [bash](<https://en.wikipedia.org/wiki/Bash_(Unix_shell)>) aliases and functions
- [keyd](https://github.com/rvaiya/keyd) binds
- Useful scripts, including things to link all these different programs together (see the `Binaries` folder)
- General purpose encryption using GnuPG
- TODO: Disk encryption guide with TPM2.0 (seamless like Windows)
- Tons of other [goodies](#goodies)!

---

- My goal is to make my configuration understandable and easy to reinstall.
- Feel free to snoop around! Take what you like, leave what's stupid.

# Getting Started
- To quickly download and install these dotfiles onto your own system, run the following:
```bash
cd
git clone --no-checkout https://github.com/Super-King-Crimson/skconfig.git
mv skconfig/.git ./
/bin/rm -rf skconfig
git reset --hard HEAD
mv .git .skconfig
exec bash -li
```
- Alternatively, you can simply `git clone` this repo, copying whatever you like into your own home directory.

# Downloads and Installations
## Optional: barebones install
- If you are setting up a minimal install without internet, `gpg`, `sudo`, or other essential packages, we have some extra work to do.

### Internet
- This section assumes you are logged in as root (`sudo -i` or `su -`).
- First we gotta find the name Linux gave to our wifi chip (its ***Network Interface Name***):
```bash
ip link show
```
- It should start with a w.
- Now, we gotta connect to the internet.
- In Debian that's controlled with `/etc/network/interfaces`, but your distro might have an easier way to do this.
- Let's use `nano` to edit this file:
```bash
# a basic text editor that's in your terminal.
# arrow keys to move around, Alt-u to undo, Ctrl-s to save, Ctrl-x to quit.
apt install nano

nano /etc/network/interfaces

# Ensure that everything in between the quotes is in the file
echo "
allow-hotplug <INTERFACE-NAME>
iface <INTERFACE-NAME> inet dhcp
    wpa-ssid <WIFI-CONNECTION-NAME>
    wpa-psk <WIFI-PASSWORD-HERE>
" &>/dev/null
```
- Now apply your changes by bringing the network interface down and up again.
```bash
ifdown <INTERFACE-NAME> --force
ifup <INTERFACE-NAME>
```

### Essential Packages
- Let's grab some packages we might not have:
```bash
apt install curl wget git gnupg -y

# technically tmux and sudo are optional. i cant live without them tho
apt install tmux sudo -y

# If on Debian, install network-manager, which includes nmtui.
# nmtui allows you to connect to wifi graphically and as non-root users
apt install network-manager -y
```

### Setting up sudo
- By default, Debian has you create a root user and an unprivileged user, and to do administrative tasks (like installing a program system wide or editing system configuration files) you must first switch to the root user by doing `su -` and then `logout` once you're done.
- While some people may prefer this, I prefer the Linux Mint/Ubuntu way, where there is no root user and you can give certain users access to the `sudo` command, which allows you to run a command as root with your password.
    - By the way, you can use `useradd` on Debian (and `adduser` on Arch and some other systems) to create a new user.

#### Giving a user sudo access
- On Debian and Debian-based distros, the group for privileged users is called `sudo`. Let's give any user in the `sudo` group access to the `sudo` command.
```bash
visudo

# ensure that what's between the quotes is in the file.
# if there is a # behind it, DELETE IT!
echo "
%sudo ALL=(ALL:ALL) ALL
" &>/dev/null
```
- Now you can give your non-root user administrative access by adding them to the `sudo` group.
```bash
usermod -aG sudo <USERNAME>
```

#### Locking the root account
- `sudo` has a great feature: if for any reason you need to login as root, you can run `sudo -i` and input your password.
- This means we can lock the root account forever and pretend it doesn't even exist!
- However, before we do this, we should verify that we can actually use sudo. If for some reason we can't, we won't be able to do administrative tasks.
- To verify we have sudo access on an account, log into it:
```bash
su <USERNAME>
```
- Once you're logged in, attempt to use sudo for something:
```bash
# for example: log back into root using sudo -i!
sudo -i
```
- This should work. Now we can lock the root account:
```bash
sudo passwd -l root
```

### Setting up GnuPG
- GPG (Gnu Privacy Guard) is Linux's encryption and signing tool. If you care about privacy and security, you should set up your GPG keys so that encryption is a seamless experience.
- Encryption is quite simple:
    - Create a public and private key pair.
    - Keep the private key on your computer.
    - Send the public key to anyone you want to be able to send encrypted messages to you.
    - Ask people for their GPG public keys so that you can send encrypted messages to them.

#### Optional: Setting up pinentry-tty
- For security reasons, `gpg` itself does not ask for your password. Instead, it runs a different program on your computer (called a ***pinentry program***) that prompts you for a password and feeds it directly to `gpg`.
    - If for some reason you want to see what pinentry program you are using currently, run:
```bash
realpath $(which pinentry)
```
- I'd recommend switching whatever pinentry you have out for `pinentry-tty`, because It Just Works (TM).
- Get it with your package manager or [build it from source](https://gnupg.org/ftp/gcrypt/pinentry/):
```bash
# obviously im gonna use the package manager. i hate compiling code
sudo apt install pinentry-tty -y
```
- Assuming you used your package manager, we have to find where `pinentry-tty` lives on our computer. Run `which pinentry-tty` and take note of the path.
- Now let's configure `gpg`:
```bash
# create gpg's configuration directory
mkdir -p ~/.gnupg

# make it so only the owner of the folder (you!) can open this directory
# if you want to learn more look up 'linux file permissions' or run 'man chmod' in a terminal
chmod 700 ~/.gnupg

# this automatically puts the output of `which pinentry-tty` at the end of this file
which pinentry-tty >> ~/.gnupg/gpg-agent.conf

nano ~/.gnupg/gpg-agent.conf
# you know the drill.
echo "
pinentry-program <PATH-TO-PINENTRY-TTY>
" &>/dev/null
```
- Save and exit, then restart gpg with `gpgconf --kill gpg-agent`. You're good! Let's make some keys.

#### Creating your keypair
- Simply run `gpg --full-generate-key` and follow the prompts.
- If you don't know what something means, simply accept the default option by clicking Enter.
    - When it asks you to put in your name and email, I put my name as my username (skc) and my email as key@myusername (key@skc)
        - You don't have to do this. I just don't want anyone with my key to know my email (your email is used as the key id)
    - The password for your gpg private key doesn't have to be very secure, because it's supposed to stay on your computer.
- Once you've finished the prompts, you can see them by running `gpg --list-keys` and `gpg --list-secret-keys`.

#### Exporting your keys to send them to people
- To get the text representation of your public key, run:
```bash
gpg --export <KEY-ID>
```
- Get pranked! This doesn't work; it'll just do weird stuff to your terminal.
- That's because `gpg` outputs raw binary, which is not human readable and can't be reliably sent over email.
- To get the ASCII, email-safe representation of any gpg message, add the `--armor` flag:
```bash
gpg --armor --export <KEY-ID>
```
- You can also redirect the output to a file you can send to people using `>`:
```bash
# asc file extension stands for ascii armor
gpg --armor --export <KEY-ID> > my-key.asc
```
- You can even export your secret key and save it to a flash drive:
```bash
# make sure to name it something different. you don't wanna accidentally send it to someone!
gpg --armor --export-secret-keys <KEY-ID> > my-secret-key.asc
```

#### Importing gpg keys
- To import a gpg key that someone sent you, simply run:
```bash
gpg --import other-key.asc
```
- This also works for private keys, however you must also input the password on the key.
- If this key is your own, you can set it to the ultimate level of trust (which just tells gpg to shut up for some commands i don't even really understand it):
```bash
gpg --edit-key <KEY-ID>
# type 'trust'
# type '5' (for ultimate level of trust)
```
- You can also trust other people's keys so gpg shuts up for them by running:
```bash
gpg --lsign-key <KEY-ID>
```

#### Basic encryption guide
- Now that you have some keys on your computer, let's send some messages!
- Encrypt a file to be read by the owner of `<KEY-ID>` by doing:
```bash
# --encrypt can be shortened to -e
# --armor can be shortened to -a
# you don't have to provide -o, by default it is <FILE-TO-ENCRYPT>.asc (--armor) or <FILE-TO-ENCRYPT>.gpg (no --armor)
gpg --encrypt --armor -r <KEY-ID> -o <OUTPUT-FILE> <FILE-TO-ENCRYPT>
```
- You can repeat `-r` as many times as you want, if you want a file that can be decrypted by multiple keys.
- You can even just make a file that is encrypted with just a password with the `--symmetric` flag:
```bash
# --symmetric can be shortened to -c
gpg --symmetric -a -o <OUTPUT-FILE> <FILE-TO-ENCRYPT>
```
- In either case, to decrypt a file just use `--decrypt`. If any of your keys unlock the file, it will do it automatically, otherwise it will ask you for a password if it was encrypted with a password.
```bash
# --decrypt can be shortened to -d
# if you omit > <OUTPUT-FILE>, will just write it directly into your terminal
gpg --decrypt > <OUTPUT-FILE>
```
- To learn more about `gpg` (and there's a lot to learn), run:
```bash
man gpg
```

## APT packages
- First, add `contrib non-free` to your repository in `/etc/apt/sources.list`
```bash
nano /etc/apt/sources.list

# ensure this is in the file
echo "
deb ... <DEBIAN-VERSION> main contrib non-free ...
deb-src ... <DEBIAN-VERSION> main contrib non-free ...
" &>/dev/null
```
- Then, enable i386 architecture:
```bash
sudo dpkg --add-architecture i386
```
- Upgrade all your current packages:
```bash
sudo apt update && sudo apt upgrade -y
```
- Now let's grab our pacakges!
```bash
sudo apt install gnupg curl wget tmux openssh-server openssh-client sshfs gcc make clang unzip zip bat eza ripgrep xclip xdotool restic htop steam steamcmd pass -y
```

## Flatpak
- Flatpaks are kinda like Linux `.exe`s: you just download them and they work.
```bash
sudo apt install flatpak
sudo flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
```
- Restart your computer, then go [here](https://flathub.org) to find some flatpaks! Here are some of my favorites:
```
Sober - roblox player
Vinegar - roblox studio
Krita - drawing tool
Parsec - remote desktop solution
Ente Auth - computer authenticator app
```

## Node Version Manager
```bash
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.42.0/install.sh | bash
nvm install node
```
- tree-sitter-cli is a dependency of my neovim config. install it:
```bash
npm install -g --allow-scripts=tree-sitter-cli tree-sitter-cli
```

## safe-rm
- A safe wrapper for rm. [Check it out!](https://github.com/Super-King-Crimson/safe-rm)
```bash
curl -sSL https://github.com/Super-King-Crimson/safe-rm/releases/download/v0.0.1/makemesafe.sh -o makemesafe.sh
chmod +x makemesafe.sh
sudo ./makemesafe.sh
/bin/rm makemesafe.sh
```

## Neovim
- The one and only!
- Make sure you have `node`, `npm`, and `tree-sitter` in your PATH.
```bash
mkdir -p ~/.local/bin
cd ~/.local/bin

/bin/rm -rf nvim nvim-linux*
# replace with architecture
wget https://github.com/neovim/neovim/releases/download/stable/nvim-linux-x86_64.tar.gz
tar -xf nvim*.tar*
/bin/rm nvim*.tar*
ln -sf ~/.local/bin/nvim*/bin/nvim ~/.local/bin/nvim
```
- When you first launch it, you'll get popups about not having certain plugins installed.
- To install them plugins, type `Ctrl-x Ctrl-x` to go into normal mode, then `:Lazy` to open up the plugin menu, and finally type `Shift-S` to install everything.
- If you're curious about how stuff works, check out `.config/nvim`.
- Don't forget `:qa!` to exit nvim!

## keyd
- First, grab `keyd` from the github repo:
```bash
git clone https://github.com/rvaiya/keyd
cd keyd
```
- Now, we build it:
```bash
make && sudo make install
```
- And enable it through `systemd` so it starts at boot and is restarted if it goes down for any reason:
```bash
sudo systemctl enable --now keyd
```
- Now, I have my keyd stuff in the custom directory `~/.config/keyd`. Let's wipe everything and link our configs:
```bash
cd ..
/bin/rm -rf keyd
sudo /bin/rm -rf /etc/keyd

sudo ln -fs ~/.config/keyd /etc/keyd
```
- Finally, we reload keyd.
```bash
sudo keyd reload
```

## Kitty
- My precious!
- You could honestly use any shell, I just think kitty is pretty.
- It also has its own graphics protocol waow. You can play videos directly in it with `mpv --vo=kitty`!
```bash
mkdir -p ~/.local/bin
curl -L https://sw.kovidgoyal.net/kitty/installer.sh | sh /dev/stdin
ln -sf ~/.local/kitty.app/bin/kitty ~/.local/kitty.app/bin/kitten ~/.local/bin/
echo 'kitty.desktop' > ~/.config/xdg-terminals.list
```

## Godot
- Go [here](github.com/godotengine/godot/releases/latest) to get the latest version of Godot, `cd` to the directory it's in, then run this:
```bash
unzip Godot*
rm Godot*.zip
mv Godot*.zip ~/.local/bin/godot
```

## Rokit
- Roblox stuff!
```bash
wget -qO- https://raw.githubusercontent.com/rojo-rbx/rokit/main/scripts/install.sh | bash
```

## Tailscale
```bash
wget -qO- https://tailscale.com/install.sh | sh
```

## Minecraft Server
- First, we have to install Java:
```bash
sudo apt install openjdk-25-jdk
```
- Now, grab the [latest MC server version](https://mcversions.net) and run it with these settings:
```bash
java -Xms2G -Xmx2G -jar server.jar --nogui
```
- Then install and configure `playit`.
```bash
curl -fsSL https://packages.playit.gg/install.sh | bash
```
- TODO: find a solution that doesn't depend on playit

## Dotnet
- https://learn.microsoft.com/en-us/dotnet/core/install/linux

## Firefox settings/smooth scroll
- Open `about:config` and set the following settings
```
ui.key.menuAccessKey = 0
```
- Then, if smooth scroll isn't working, run this and relogin
```bash
echo export MOZ_USE_XINPUT2=1 | sudo tee /etc/profile.d/use-xinput2.sh 
```

# Goodies
- This is for the more complicated stuff. Dualbooting, encryption, all that jazz.

## ILab setup for rutgers
- Go [here](https://resources.cs.rutgers.edu/docs/setting-up-kerberos-support-for-your-home-or-office-machine/) and follow all instructions that don't involve editing files
    - Once you finish the section `Set up Kerberos config file` come back
- Add this to `$HOME/.ssh/config`:
```
Host *
    ServerAliveInterval 60
    ServerAliveCountMax 3

Host ilab
    HostName ilab.cs.rutgers.edu
    User rnd61
    GSSAPIAuthentication yes
    GSSAPIDelegateCredentials yes
    GSSAPITrustDNS yes
```
- Add this to `/etc/krb5.conf`:
```
[libdefaults]
default_realm = CS.RUTGERS.EDU
noaddresses = true
forwardable = true
renew_lifetime = 365d
default_ccache_name = /home/%{username}/.ssh/krb5cc

[realms]
CS.RUTGERS.EDU = {
    kdc = https://services.cs.rutgers.edu/KdcProxy
    http_anchors = FILE:/opt/local/etc/isrgrootx1.pem
}
```
- Run the following script, replacing YOUR-NET-ID and entering your password when prompted
```bash
ARMOR_PATH="$HOME/.ssh/skc-armor"
mkdir -p $ARMOR_PATH
curl -o "$ARMOR_PATH/rutty.armor" https://services.cs.rutgers.edu/cgi-bin/anonticket.pl >/dev/null 2>&1
# these values aren't real, we're basically just saying keep them active as long as the server will allow
kinit -T "$ARMOR_PATH/rutty.armor" -l 1000d -r 1000d YOUR-NET-ID@CS.RUTGERS.EDU
```
- Set up a cron job that automatically calls kinit to renew your auth
- Oh also did you know you can type `<CR>~.` to instantly terminate an ilab session, even if its frozen?
    - Shoutouts to Gemini such a wealth of knowledge

## Encryption with TPM2.0
- If you like having an encrypted Linux laptop but don't like typing two passwords, this is for you!
- The Debian installer actually allows you to encrypt your devices at setup, so to avoid having to be a Linux guru, just backup your important files and reinstall.
- TODO: Make a guide to encrypt files in place

### Reinstall notes
- Make sure to put `/boot` on a 1GiB partition, and make your EFI partition mounted at `/boot/efi` and also make it 1GiB.
- Then, [set up systemd-boot](#optional-switching-to-systemd-boot-debian), this setup requires it.

### Secure Boot
- We will have to remove GRUB for this. Run the following:
```bash
sudo apt purge --allow-remove-essential grub-common grub-efi-amd64 grub-efi-amd64-bin grub-efi-amd64-signed grub2-common
sudo apt autoremove --purge
```
- Now, run `sudo dpkg-reconfigure systemd-boot`. Now that GRUB is gone, this will generate a shim-signed binary. You can now turn on Secure Boot, everything should work fine.

### Switching to dracut
- Install `dracut`, an alternative to `initramfs` that loads the TPM drivers early and reads them to unlock your computer.
    - This probably doesn't mean anything to you (sure as hell doesn't for me). Just follow the instructions.
    - Make sure you don't lose power. If your computer shuts down at this point your system will become unbootable.
```bash
sudo apt install dracut-core dracut -y
```
- We have to configure dracut. We will be editing two files, make sure they match exactly.
- Open up `/etc/crypttab`, and take note of the crypt name (first column) and the UUID.
- ***This also assumes you're using ext4. See below for a section for BTRFS.***

```bash
# /etc/dracut.conf.d/setup.conf
hostonly="yes"
hostonly_cmdline="no"
add_dracutmodules+=" systemd systemd-initrd crypt drm "
```
```bash
# /etc/kernel/cmdline
rd.luks.name=<CRYPT-UUID>=<CRYPT-NAME> root=/dev/mapper/<CRYPTNAME> rw quiet
```
- Nearly there. Now we have to regenerate our kernel image with dracut.
```bash
cd /boot
ls
```
- For each kernel image you have (`/boot/vm-linuz-KERNEL-VERSION>`), run:
```bash
kernel-install add <KERNEL-VERSION> /boot/vmlinuz-<KERNEL-VERSION>
```

#### BTRFS
- ***If you're using BTRFS***, add btrfs as a dracut module (don't forget the trailing space!) and add the root options with your root subvolume to `/etc/kernel/cmdline` before you run the `kernel-install` commands.
```bash
# /etc/dracut.conf.d/setup.conf
hostonly="yes"
hostonly_cmdline="no"
add_dracutmodules+=" systemd systemd-initrd crypt drm btrfs "
```
```bash
# /etc/kernel/cmdline
rd.luks.name=<CRYPT-UUID>=<CRYPT-NAME> rootflags=subvol=<BTRFS-SUBVOL> root=/dev/mapper/<CRYPTNAME> rw quiet
```

### Enrolling motherboard chip
- Finally, install the necessary tools to enroll your device. Make sure Secure Boot is on.
```bash
sudo apt install tpm2-openssl tpm2-tools
```
- Now, find your encrypted partition and run this to link it to the TPM chip on your motherboard:
```bash
sudo systemd-cryptenroll --tpm2-device=auto --tpm2-pcrs="7" /dev/<YOUR-CRYPT-DEVICE>
```
- Here, the 7 means Secure Boot status. If you turn Secure Boot off, this will no longer work.
- At this point you should probably change your password to something more secure:
```bash
sudo cryptsetup luksAddKey /dev/<YOUR-CRYPT-DEVICE>
# input a secure password, it can be as long as you like
```
- And don't forget to remove the old password:
```bash
sudo cryptsetup luksRemoveKey /dev/<YOUR-CRYPT-DEVICE>
# input the insecure password
```

## Encrypted BTRFS fstab
```bash
# /etc/fstab: static file system information.
#
# Use 'blkid' to print the universally unique identifier for a
# device; this may be used with UUID= as a more robust way to name devices
# that works even if disks are added and removed. See fstab(5).
#
# systemd generates mount units based on this file, see systemd.mount(5).
# Please run 'systemctl daemon-reload' after making changes here.
#
# <file system> <mount point>   <type>  <options>       <dump>  <pass>
/dev/mapper/sda3_crypt /               btrfs   defaults,noatime,compress=zstd,subvol=@rootfs 0       0
# swapfile
/dev/mapper/sda3_crypt /swap btrfs defaults,noatime,subvol=@swap 0 0
/swap/swapfile none swap defaults 0 0
# /boot was on /dev/sda1 during installation
UUID=??? /boot           ext4    defaults        0       2
# /boot/efi was on /dev/sda2 during installation
UUID=???  /boot/efi       vfat    umask=0077      0       1
```

## Chroot help
- When `chroot`ing, you often want to bind certain virtual filesystems to your mount environment so you can access them and run commands that access them.
- This is a nice little script that does that:
```bash
mnt=/mnt

for i in /dev /dev/pts /proc /sys /run; do
    mount --bind $i $mnt$i
done

mount -t efivarfs efivarfs $mnt/sys/firmware/efi/efivars/
```

## Dual Booting
- First, ensure you have systemd-boot. You may already have it, but if you're on Debian you start with `GRUB` instead. The following guide will help you switch.

### Optional: Switching to systemd-boot (DEBIAN)
- First, we need to make a `/etc/kernel/cmdline`, which informs `systemd-boot` how our computer is structured and where everything is mounted.
    - Luckily, the Linux kernel stores the parameters it is passed for this at `/proc/cmdline`, so we can run the following command to do most of the work for us:
```bash
cat /proc/cmdline >> TEMPFILE
```
- Now edit `TEMPFILE`, remove anything with `initrd=...` or `BOOT_IMAGE=...`.
- Now copy it back:
```bash
sudo mv -f TEMPFILE /etc/kernel/cmdline
```
- You should be good to install `systemd-boot` now.
```bash
sudo apt update
sudo apt install systemd-boot efibootmgr
```
- Remember you can run `sudo apt --fix-broken install` and then re-run the first install command if it doesn't work.
- Reboot to see if systemd works. ***Make sure to turn off Secure Boot***, as Secure Boot will not work with this setup by default.
- Check [this out](#secure-boot) if you want to keep Secure Boot enabled.
- Additionally, check [this out](https://www.freedesktop.org/software/systemd/man/latest/loader.conf.html) to see the options for `/boot/efi/loader/loader.conf`.

### Shrinking your partitions
- You will need to make some space for your new OS. The easiest way to do this is by getting another ISO image that comes with the `GParted` application (linux mint) and shrinking the large partition using a GUI, but that's too easy. We're Linux users!
    - Instead, flash Ventoy on a USB, put Arch Linux on it, then boot into it.

#### Shrinking filesystem
- Shrinking a partition must be done from the inside out. First the filesystem, then any encrypted volumes (if you have any), then the partition itself.

##### Optional: Shrinking encrypted volume (LUKS)
- If the partition you want to resize is encrypted with LUKS, you'll have to open and map it:
```bash
cryptsetup open /dev/sdXN cryptroot
```
- Now proceed, replacing `/dev/sdXN` with `/dev/mapper/cryptroot`.
---

#### Shrinking filesystem, cont.
- You can find the partition you want to shrink by running `lsblk -o NAME,SIZE,FSTYPE`. Now mount it to `/mnt`.
```bash
mount /dev/sdXN /mnt
```
- Take note of its size with `df -h /mnt`, then unmount it with `umount /mnt`.
- Now resize it (leave at least 100GiB for your other OS, but you probably want more).
    - Additionally, leave yourself a safety buffer so you don't delete any data by accident (so in our case, we could shrink it by 102GiB instead of 100GiB).
```bash
e2fsck -f /dev/sdXN # required even tho it doesn't really do anything
resize2fs /dev/sdXN ???G
```
- If using encryption, don't forget to close the crypt here so the block device is no longer in use:
```bash
cryptsetup close cryptroot
```

#### Shrinking partition
- Now you want to shrink the partition: run `fdisk /dev/sdX`.
- Remember, you want the partition size to be 2GiB bigger than your filesystem. Be careful!
```
p - print partition table (to get size and partition number)
e - resize partition
q - quit and discard changes
w - quit and write changes
```
- Now you can do whatever you want with the free space.

## SSH
### Windows
- Open powershell as administrator
- Run this to install the SSH client and server
```sh
Add-WindowsCapability -Online -Name OpenSSH.Server~~~~0.0.1.0
Add-WindowsCapability -Online -Name OpenSSH.Client~~~~0.0.1.0

# Set the service to start automatically on boot
Set-Service -Name sshd -StartupType Automatic

# Start the SSH server service right now
Start-Service sshd
```
- Explicitly disallow password logins:
```sh
notepad.exe C:\ProgramData\ssh\sshd_config
# Change this line
# PasswordAuthentication no
```
- Create a local ssh key by doing this:
```sh
ssh-keygen -t ed25519
```
- Then copy your ssh public key to the list of authorized admin keys
```sh
cat ~/.ssh/id_ed25519.pub | sc C:\ProgramData\ssh\administrators_authorized_keys
```
- **DO *NOT* THE REDIRECTION OPERATOR (>/>>)!**
    - Windows automatically encodes this as UTF-16, which will not be read by OpenSSH
    - To check if a file is encoded as UTF-16, run the following command.
    - If the first 2 numbers are 255 254 or 254 255, it is in UTF-16. Rewrite it with the `cat` | `sc` command above.
```sh
cat -Encoding Byte -TotalCount 4
```
- You should now be able to ssh by doing `ssh localhost`. To allow a different device to ssh:
    - Create the ssh key on that device (`ssh-keygen`)
    - Send the file to the host device and run this:
```sh
$path = "<INSERT-PATH-HERE>"
cat $path | ac C:\ProgramData\ssh\administrators_authorized_keys
```

### Linux
- Run this:
```sh
sudo apt update
sudo apt install openssh-server -y
sudo systemctl enable --now sshd
```
- To automatically log in to a user, run this:
```sh
mkdir -p ~/.ssh
chmod 700 ~/.ssh
touch ~/.ssh/authorized_keys
chmod 600 ~/.ssh/authorized_keys

# This actually adds the key from that file
cat <KEYNAME>.pub >> ~/.ssh/authorized_keys
```
- To disable password access into your server, edit `/etc/ssh/sshd_config`
```sh
# Change these settings:
PasswordAuthentication no
ChallengeResponseAuthentication no
KbdInteractiveAuthentication no

# Then run:
sudo systemctl restart ssh
```

## AppImage installation
- **NOTE: DO NOT GET APPIMAGELAUNCHER! IT'S NOT THERE YET**
- To install an appimage yourself (get the shortcuts and such):
```bash
chmod +x ./the.AppImage
./the.AppImage --appimage-extract
cd squashfs-root
```
- Copy out the images you need into `~/.local/share/icons/scalable`
- Copy the .desktop file into `~/.local/share/applications`
```bash
mv squashfs-root ~/.local/bin/<SOMETHING-RELATED-TO-APPNAME>
cd ~/.local/bin/
ln -s ~/.local/bin/<NAME-OF-EXECUTABLE> ~/.local/usr/bin/<NAME-OF-EXECUTABLE>
```
- Save these files into `~/Documents/AppImages` for ease of reinstalling

## Allowing insecure APT packages
- Go to `/etc/apt/sources.list.d/`
- Copy the `deb/deb src` fields of the package you want to add
- Add this line:
```
deb [ allow-insecure=true ] uri suite [component1] [component2] [...]
deb-src [ allow-insecure=true ] uri suite [component1] [component2] [...]

OR

Types: deb deb-src
URIs: uri
Suites: suite
Components: [component1] [component2] [...]
allow-insecure: true
```

## Godot/Unity setup with Neovide
- I actually [cooked](https://github.com/Super-King-Crimson/neovim-gamedev-bridge/blob/main/README.md)

## Visual Novel setup (STEAM)
- Install Steam with all the driver requirements and ish
- [Download](https://github.com/sonic2kk/steamtinkerlaunch/releases/latest) and [install](https://github.com/sonic2kk/steamtinkerlaunch/wiki/Installation#local-non-root) SteamTinkerLaunch
    - Installation script (run in the same folder you downloaded to):
```bash
tar -xf steamtinkerlaunch-12.12.tar.gz
/bin/rm steamtinkerlaunch-12.12.tar.gz
cd steamtinkerlaunch-12.12
./steamtinkerlaunch lang=lang/english.txt
cp ./lang/english.txt ~/.config/steamtinkerlaunch/lang
./steamtinkerlaunch compat add
cd ..
mv steamtinkerlaunch-12.12 ~/.local/bin
cd ~/.local/bin
ln -s steamtinkerlaunch-12.12/steamtinkerlaunch steamtinkerlaunch
```
- Run `steamtinkerlaunch yad ai` to download yad (a dependency)
- restart steam
- go [to the agent download](https://github.com/0xDC00/agent/releases/tag/nightly) and download the win32-x64 version
    - unzip it and save the whole folder
- Open Steam and click on the visual novel you want to read
- Go to settings (gear or right click) > Properties > Compatibility > Force the use of a specifc Steam Play compatibility tool
    - select Steam Tinker Launch
- Change the launch options of the game to `steamtinkerlaunch %command%`
- Click Play on your game, and when the menu pops up, click Main Menu
    - At the bottom of the screen click Game Menu
    - Change the following settings:
```md
Requester timeout: 2
Use custom command: y
Custom command: path/to/agent/executable.exe
Fork custom command: y
Force Proton with custom command: y
Wait for custom command: 1

Scroll down a lot...

Proton Options > Proton version: anything
```
- click Save and Play
- Once the game launches, go to the agent window
    - Click the crosshair icon in the target box
    - Click the vn window
    - Click the script dropdown, find your game
    - Go to settings, disable Machine Translate
    - Take note of the WebSocketServer (the 4 digits after the localhost)
    - Make sure clipboard is enabled
    - You can now minimize this or throw it onto another desktop you don't need it
- Go to [this](https://renji-xd.github.io/texthooker-ui/) website
    - Click the gear
    - Change the 4 numbers at the end of ws://localhost:xxxx to the WebSocketServer 4 numbers
    - Click the play button at the top of the screen
    - Start reading your visual novel, text should appear in the browser for you to scan with Yomitan!
- ***Note:*** if the notifications get annoying, go to `~/.config/steamtinkerlaunch/global.conf` and set `USENOTIFIER="0"`

# Retired
- vscode(ium)
- wondershaper
- Git Credential Manager
    - Just use ssh for god's sake
- ahk_x11
    - Weird bug where when i clicked my Ctrl-h bind too fast it held down control and made all my keymaps weird
- AppImageLauncher
    - Broke `man` for some reason
- neovide
    - Replaced by kitty
- input remapper
    - replaced with keyd, wasn't working on kde
- Rust
    - Yeah this is useless and compiling takes forever
    - Ok. its not useless. its just i dont use it. grrr

# TODO
### Optional: Encrypting over a drive in use (LUKS)
- Again, back up important files. Make sure you have a consistent source of power, too.
- Flash Ventoy onto a drive, put an Arch Linux ISO on it, and boot into it.

#### /efi and /boot
- First, you probably have to move /boot and /efi off of your root partition, otherwise your system won't even have the tools to decrypt your data.
- Run `fdisk /dev/sdXN` and enter p to check the partition table.
    - Our goal is to have a ~1GiB Linux filesystem partition, and a ~1GiB EFI System partition.
    -  If you don't have those, create them:
```
n - add new partition
p - print partition table
t - change partition type
w - write and quit
q - discard and quit
```
- Now create some filesystems so we can write data into them:
```bash
mkfs.fat -F 32 /dev/sdXN   # into the newly created EFI system partition
mkfs.ext4 /dev/sdXN        # into the newly created Linux filesystem partition
```
- If you have two EFI system partitions now, mount the one that you didn't just make to `/mnt/efi_old` and the new one to `/mnt/efi`, and copy all the files from old to new.
```bash
mkdir -p /mnt/efi_old /mnt/efi
mount /dev/sdXM /mnt/efi_old
mount /dev/sdXN /mnt/efi
# don't forget the -a option, it does system timestamps and everything
cp -a /mnt/efi_old/. /mnt/efi
# unmounts everything
umount -R /mnt
/bin/rm -rf /mnt/*
```
- And do the same with the a small EFI system partition if it was a smaller boot partition.
- Now use `fdisk` to remove the partitions we don't need.

    - Shrink your root partition by 8GiB using [this guide](#shrinking-your-partitions) (so filesystem should shrink by 9GiB).
- Now run `fdisk`, and create a new 1GiB partition for `/boot`
- Now, run the following:
```bash
cryptsetup reencrypt --encrypt --type luks2 --reduce-device-size 32m /dev/sdXN
```
- Confirm, and ensure for the whole process you do not lose power.
- Once you're done, you have a few more things to do.

- If you don't want to run dangerous commands and dig through system files, reinstall your OS and set up encryption that way. Make sure to create separate 1GiB partitions for `/efi` and `/boot`.
