#!/bin/sh
# Installs the Ventrite cursors for the current user. No admin rights (sudo) needed.
#   bash install.sh      install, or update
#   bash uninstall.sh    remove, and bring the previous cursors back
set -eu

name=Ventrite
here=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
icons="${XDG_DATA_HOME:-$HOME/.local/share}/icons"
theme="$icons/$name"
link="$HOME/.icons/$name"          # some apps only look in this older place
saved="$theme/previous-theme"

if [ "$(id -u)" = 0 ]; then
    echo "Please run this without sudo, as your normal user."
    exit 1
fi

# which desktop is running, and where it keeps the cursor setting
kind=other
schema=
case $(printf '%s' "${XDG_CURRENT_DESKTOP:-}" | tr '[:upper:]' '[:lower:]') in
    *cinnamon*) kind=gsettings; schema=org.cinnamon.desktop.interface ;;
    *mate*) kind=gsettings; schema=org.mate.peripherals-mouse ;;
    *gnome* | *unity* | *budgie*) kind=gsettings; schema=org.gnome.desktop.interface ;;
    *xfce*) kind=xfce ;;
    *kde*) kind=kde ;;
    *lxqt*) kind=lxqt ;;
esac

current_theme() {
    case $kind in
        gsettings) gsettings get "$schema" cursor-theme 2>/dev/null | tr -d "'" || true ;;
        xfce) xfconf-query -c xsettings -p /Gtk/CursorThemeName 2>/dev/null || true ;;
        kde)
            for tool in kreadconfig6 kreadconfig5; do      # Plasma 6, Plasma 5
                if command -v "$tool" >/dev/null 2>&1; then
                    "$tool" --file kcminputrc --group Mouse --key cursorTheme --default breeze_cursors 2>/dev/null || true
                    break
                fi
            done ;;
    esac
}

# use_theme NAME; an empty name means the desktop's own default
use_theme() {
    case $kind in
        gsettings)
            if [ -n "$1" ]; then gsettings set "$schema" cursor-theme "$1" 2>/dev/null
            else gsettings reset "$schema" cursor-theme 2>/dev/null; fi ;;
        xfce)
            if [ -n "$1" ]; then xfconf-query -c xsettings -p /Gtk/CursorThemeName -n -t string -s "$1" 2>/dev/null
            else xfconf-query -c xsettings -p /Gtk/CursorThemeName -r 2>/dev/null; fi ;;
        kde) plasma-apply-cursortheme "${1:-breeze_cursors}" >/dev/null 2>&1 ;;
        *) return 1 ;;
    esac
}

if [ "${1:-}" = "--uninstall" ]; then
    now=$(current_theme)
    if [ "$now" = "$name" ]; then
        previous=
        if [ -f "$saved" ]; then previous=$(cat "$saved"); fi
        if use_theme "$previous"; then echo "Your previous cursors are back."
        else echo "Please pick another cursor theme in your settings."; fi
    elif [ -z "$now" ]; then      # this desktop's setting can't be read
        echo "If $name is still selected in your settings, pick another cursor theme there."
    fi
    if [ -L "$link" ]; then rm -f "$link"; fi
    rm -rf "$theme"
    echo "$name cursors were removed."
    exit 0
fi

if [ ! -f "$here/$name.tar.gz" ]; then
    echo "$name.tar.gz is missing. Extract the whole download first, then run this again."
    exit 1
fi

before=$(current_theme)
mkdir -p "$icons" "$HOME/.icons"

# unpack to a temporary folder first, so a damaged download can't break cursors already in use
temp=$(mktemp -d "$icons/.$name.XXXXXX")
trap 'rm -rf "$temp"' EXIT
trap 'exit 1' HUP INT TERM
if ! tar -xzf "$here/$name.tar.gz" -C "$temp" || [ ! -f "$temp/$name/cursors/default" ]; then
    echo "$name.tar.gz is damaged. Download it again, then run this again. Nothing was changed."
    exit 1
fi
mkdir -p "$theme"
rm -rf "$theme/cursors"
mv "$temp/$name/cursors" "$theme/cursors"
mv -f "$temp/$name/index.theme" "$theme/index.theme"
if [ -n "$before" ] && [ "$before" != "$name" ]; then printf '%s\n' "$before" > "$saved"; fi
if [ ! -e "$link" ] && [ ! -L "$link" ]; then ln -s "$theme" "$link"; fi

if use_theme "$name"; then
    echo "Done. Enjoy your $name cursors!"
    echo "Apps that are already open may need a restart."
elif [ "$kind" = lxqt ]; then
    echo "Almost done. Open Preferences > LXQt Settings > Appearance > Cursor,"
    echo "choose $name, then sign out and back in."
else
    echo "The files are installed. Now choose $name as the cursor theme in your settings."
fi
