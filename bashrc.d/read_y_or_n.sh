### read y or n from keyboard

read_y_or_n(){
    input=""
    while [[ "$input" != "y" && "$input" != "n" ]]; do
        read -p "$1 (y/n) " input; echo >&2
    done
    echo $input
}
