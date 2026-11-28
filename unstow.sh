#!/usr/bin/env bash

### unstow dotfiles

for file in $(find .); do
  if [ -f "$file" ]; then
    destiny="/home/jotix/$(echo $file | sed 's/.\///')"
    if [[ -f "$destiny" ]] || [[ -L "$destiny" ]]; then
      echo "deleting the file $destiny"
      rm $destiny
    fi
  fi
done

