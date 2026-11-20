#!/bin/fish
rm -rf .config/
mkdir -p .config/

for dir in foot hypr nvim tmux waybar fish
    rsync -a ~/.config/$dir/ .config/$dir/
end
