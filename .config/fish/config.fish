function fish_greeting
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
