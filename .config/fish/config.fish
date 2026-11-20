# source /usr/share/cachyos-fish-config/cachyos-config.fish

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

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

set -gx JEV_API_KEY (cat ~/.jev_api_key)

function _disable_git_prompt_on_sshfs --on-variable PWD
    if string match -q "$HOME/studium*" $PWD
        set -gx GIT_OPTIONAL_LOCKS 0
    end
end
