starship init fish | source
fish_add_path $HOME/.cargo/bin
set -g fish_greeting

alias ls 'eza --icons=auto'
alias ccw 'cc -Wall -Werror -Wextra'
alias nv nvim
alias p3 python3
alias norm 'watch -c norminette'
alias pnorm 'flake8 ;; mypy .'

if status is-interactive
    # Commands to run in interactive sessions can go here
end
