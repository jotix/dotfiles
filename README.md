# jotix dotfiles

# some notes

## packages to install

    sudo dnf install neovim fastfetch eza lazygit qrencode zbar

## add to ~/.bashrc file

    # User specific aliases and functions
    if [ -d ~/.config/bashrc.d ]; then
        for rc in ~/.config/bashrc.d/*; do
            if [ -f "$rc" ]; then
                . "$rc"
            fi
        done
    fi

## intall lastest version of nushell

    echo "[gemfury-nushell]
    name=Gemfury Nushell Repo
    baseurl=https://yum.fury.io/nushell/
    enabled=1
    gpgcheck=0
    gpgkey=https://yum.fury.io/nushell/gpg.key" | sudo tee /etc/yum.repos.d/fury-nushell.repo
    sudo dnf install -y nushell

## udev rules  > /mnt/etc/udev/rules.d/99-jotix.rules

    ### ATmega32U2
    SUBSYSTEMS=="usb", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2ff0", TAG+="uaccess"
    ### XPrinter XP-58 ESC printer
    SUBSYSTEMS=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="070b", MODE="0666"
    ### Keycron Q1 HE keyboard
    SUBSYSTEMS=="usb", ATTRS{idVendor}=="3434", ATTRS{idProduct}=="0b10", TAG+="uaccess"
    ### LOGA Yaksa keyboard 342d:e4af
    SUBSYSTEMS=="usb", ATTRS{idVendor}=="342d", ATTRS{idProduct}=="e4af", TAG+="uaccess"
    ### usblp
    KERNEL=="lp*", SUBSYSTEM=="usb", GROUP="lp", MODE="0660"

## dd iso file in USB device

    dd bs=4M if=path/to/archlinux-version-x86_64.iso of=/dev/disk/by-id/usb-My_flash_drive conv=fsync oflag=direct status=progress

## creating 7z encypted file

    s7z a \
        -t7z -m0=lzma2 -mx=9 -mfb=64 \
        -md=32m -ms=on -mhe=on -p'eat_my_shorts' \
        archive.7z dir1

## IP camera as webcam

    sudo modprobe v4l2loopbak-dkms

