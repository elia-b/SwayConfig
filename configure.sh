#!/bin/bash

script_dir="$(dirname "$(realpath "${BASH_SOURCE[0]}")")"

mkdir -p $HOME/.config 
mkdir -p $HOME/.local/bin
mkdir -p $HOME/Pictures/Screenshots

for app in mimeapps.list system-images foot ghostty waybar sway swaylock rofi dunst cmus opencode cava imv zathura; do
  src="$script_dir/$app"
  tgt="$HOME/.config/$app"

  if [[ -e "$tgt" ]]; then
      echo "⚠ WARNING: $tgt already exists — not replacing"
      continue
  fi
  ln -sf "$src" "$tgt"
  echo "Linked $src   $tgt"
done

settings=(
    "darktable/darktablerc"
)

for config in "${settings[@]}"; do
    target="$HOME/.config/$config"
    settings_file="$script_dir/$config.settings"

    if [ -f "$target" ]; then
        if [ -f "$settings_file" ]; then
            while IFS='=' read -r key value; do
                [[ -z "$key" || "$key" =~ ^# ]] && continue

                if grep -q "^${key}=" "$target"; then
                    sed -i "s|^${key}=.*|${key}=${value}|" "$target"
                    echo "Overwritten ${key}=${value} in $target"
                else
                    echo "${key}=${value}" >> "$target"
                fi
            done < "$settings_file"
        else
            echo "Settings file not found: $settings_file"
        fi
    else
        echo "Config file not found: $target"
    fi
done

# rm -rf "$script_dir/rofi/nerd-fonts"
# source "$script_dir/rofi/download-icons.sh"


# Link extra .desktop files
mkdir -p "$HOME/.local/share/applications"

for app in applications/*.desktop; do
    [[ -f "$app" ]] || continue

    src="$script_dir/$app"
    tgt="$HOME/.local/share/applications/$(basename "$app")"

    if [[ -e "$tgt" ]]; then
        echo "⚠ WARNING: $tgt already exists — not replacing"
        continue
    fi

    ln -s "$src" "$tgt"
    echo "Linked $src   $tgt"
done


# Add scripts to .local/bin
for app in bin/*; do
    [[ -f "$app" ]] || continue

    src="$script_dir/$app"
    tgt="$HOME/.local/$app"

    if [[ -e "$tgt" ]]; then
        echo "⚠ WARNING: $tgt already exists — not replacing"
        continue
    fi

    ln -s "$src" "$tgt"
    echo "Linked $src → $tgt"
done

for conf in .bash_profile; do
  src="$script_dir/$conf"
  tgt="$HOME/$conf"

  if [[ -e "$tgt" ]]; then
      echo "⚠ WARNING: $tgt already exists — not replacing"
      continue
  fi

  ln -sf "$src" "$tgt"
  echo "Linked $src   $tgt"
done


# Link cursor themes into ~/.icons
mkdir -p "$HOME/.icons"

for theme in "$script_dir"/cursor/*/; do
    [[ -d "$theme" ]] || continue

    src="${theme%/}"
    tgt="$HOME/.icons/$(basename "$src")"

    if [[ -e "$tgt" ]]; then
        echo "⚠ WARNING: $tgt already exists — not replacing"
        continue
    fi

    ln -s "$src" "$tgt"
    echo "Linked $src → $tgt"
done
