# jotix dotfiles

# some notes

## add to ~/.bashrc file

    # User specific aliases and functions
    if [ -d ~/.config/bashrc.d ]; then
        for rc in ~/.config/bashrc.d/*; do
            if [ -f "$rc" ]; then
                . "$rc"
            fi
        done
    fi

## dd iso file in USB device

    dd bs=4M if=path/to/archlinux-version-x86_64.iso of=/dev/disk/by-id/usb-My_flash_drive conv=fsync oflag=direct status=progress

## creating 7z encypted file

    s7z a \
        -t7z -m0=lzma2 -mx=9 -mfb=64 \
        -md=32m -ms=on -mhe=on -p'eat_my_shorts' \
        archive.7z dir1

## IP camera as webcam

    sudo modprobe v4l2loopbak-dkms

