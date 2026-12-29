#!/usr/bin/env bash

yma_dir="$HOME"
if [ -f "$HOME/.bashrc_local_env" ]; then
    source "$HOME/.bashrc_local_env"
fi
[[ $- == *i* ]] || return 0

# Functions
source ~/.shell/functions.sh

# Allow local customizations in the ~/.shell_local_before file
if [ -f ~/.shell_local_before ]; then
	source ~/.shell_local_before
fi

# Allow local customizations in the ~/.bashrc_local_before file
if [ -f ~/.bashrc_local_before ]; then
	source ~/.bashrc_local_before
fi

# Settings
source ~/.bash/settings.bash

# Custom prompt
source ~/.bash/prompt.bash

# Aliases
source ~/.shell/aliases.sh

# External settings
source ~/.shell/external.sh

# Custom exports (like nnn plugins)
source ~/.shell/exports.sh

# Allow local customizations in the ~/.shell_local_after file
if [ -f ~/.shell_local_after ]; then
	source ~/.shell_local_after
fi

# Allow local customizations in the ~/.bashrc_local_after file
if [ -f ~/.bashrc_local_after ]; then
	source ~/.bashrc_local_after
fi
