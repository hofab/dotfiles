function claude-docker --description 'Run Claude Code in Docker, per-project'
    set -l dir (pwd)
    docker run -it --rm \
        -e CLAUDE_CONFIG_DIR=/home/node/.claude \
        -v "$HOME/.claude":/home/node/.claude \
        -v "$dir":"$dir" \
        -w "$dir" \
        claude-code-dev claude $argv
end
