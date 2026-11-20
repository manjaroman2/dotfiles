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
