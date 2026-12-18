#
# ~/.bash_profile
#

# Login environment (PATH, EDITOR, ...) so that sway inherits it
[[ -f ~/.profile ]] && . ~/.profile

if [ -z "$WAYLAND_DISPLAY" ] && [ -n "$XDG_VTNR" ] && [ "$XDG_VTNR" -eq 1 ] ; then
    exec sway
fi
[[ -f ~/.bashrc ]] && . ~/.bashrc
