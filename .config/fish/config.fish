function fish_greeting
end

function dev
    if test (count $argv) -eq 0
        set -e TMUX
        set SESSION dev

        if not tmux has-session -t "=$SESSION" 2>/dev/null
            tmux new-session -d -s "$SESSION" fish
            tmux new-window -t "$SESSION" fish
            tmux new-window -t "$SESSION" fish
            tmux select-window -t "$SESSION:1"
        end

        if test -n "$TMUX" then
            tmux switch-client -t "$SESSION"
        else
            tmux attach -t "$SESSION"
        end

        return 1
    end
end

function vi
    if test (count $argv) -eq 0
        nvim .
    else
        nvim $argv
    end
end

function qrenderdoc
    WAYLAND_DISPLAY=qrenderdoc /usr/bin/qrenderdoc
end

export PATH="$PATH:$HOME/bin/"
export PATH="$PATH:$HOME/.cargo/bin/"
export PATH="$PATH:/usr/local/texlive/2025/bin/x86_64-linux"

#pyenv
set -x PYENV_ROOT $HOME/.pyenv
fish_add_path $PYENV_ROOT/bin
pyenv init - | source

# Interactive shell features
if status is-interactive
    # Enable command history autosuggestions
    set -g fish_autosuggestion_enabled 1

    # Enable syntax highlighting
    set -g fish_color_autosuggestion brblack
    set -g fish_color_command green
    set -g fish_color_error red
end

# Load completions
# fish_update_completions
