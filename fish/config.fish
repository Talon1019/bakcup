if status is-interactive
	set fish_greeding
end

starship init fish | source

alias dotfiles='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'
if status is-interactive
    fastfetch
end
set -U fish_greeting ""
