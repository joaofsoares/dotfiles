alias vi="nvim"
alias vim="nvim"

fish_add_path -g ~/Development/installs/zls ~/Development/installs/zig ~/Development/installs/ols ~/Development/installs/odin

if status is-interactive
and not set -q TMUX
    exec tmux
end
