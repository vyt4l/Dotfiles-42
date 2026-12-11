starship init fish | source
alias ls 'eza --icons=auto'
alias ccw 'cc -Wall -Werror -Wextra'
alias nv nvim
alias norm 'watch -c norminette'
fish_add_path $HOME/.cargo/bin
set -g fish_greeting

if status is-interactive
    # Commands to run in interactive sessions can go here
end
