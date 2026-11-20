function tcd
    if test (count $argv) -eq 0
        echo "usage: tcd <directory>"
        return 1
    end

    set dir $argv[1]

    tmux send-keys -t dev:shell1 "cd $dir" Enter
    tmux send-keys -t dev:shell2 "cd $dir" Enter
    tmux send-keys -t dev:shell3 "cd $dir" Enter
end
