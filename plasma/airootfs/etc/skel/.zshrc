# All instructions have been removed to save some space.
# Please refer to https://github.com/ohmyzsh/wiki

export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="duellj"
plugins=(zsh-syntax-highlighting zsh-autosuggestions)
source $ZSH/oh-my-zsh.sh

# display motd
cat /etc/motd
