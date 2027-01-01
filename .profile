export PATH="$HOME/.local/bin:$PATH"
#!/usr/bin/env sh

if [ -n "$BASH_VERSION" ]; then
    # include .bashrc if it exists
    if [ -f "$HOME/.bashrc" ]; then
        . "$HOME/.bashrc"
    fi
fi

# Rust/Cargo
[ -f "$HOME/.local/share/cargo/env" ] && . "$HOME/.local/share/cargo/env"

# Deno
[ -f "$HOME/.deno/env" ] && . "$HOME/.deno/env"

# Qt OpenGL fix
export QT_XCB_GL_INTEGRATION=xcb_glx

# Display scaling (Qt/GTK)
[ -f "$HOME/.config/display-scale.env" ] && . "$HOME/.config/display-scale.env"
. "$HOME/.local/share/cargo/env"

# >>> juliaup initialize >>>

# !! Contents within this block are managed by juliaup !!

case ":$PATH:" in
    *:"${HOME}/.juliaup/bin":*)
        ;;

    *)
        export PATH="${HOME}/.juliaup/bin"${PATH:+:${PATH}}
        ;;
esac

# <<< juliaup initialize <<<

export PATH="$HOME/.elan/bin:$PATH"


# Added by Antigravity CLI installer
export PATH="/home/klein/.local/bin:$PATH"

