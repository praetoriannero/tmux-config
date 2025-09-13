mkdir -p $HOME/.local/bin/tmux
cp .tmux.conf $HOME/
cp tmux-fix.sh $HOME/.local/bin/tmux/tmux-fix.sh

ALIASCMD="alias tmux-fix=$HOME/.local/bin/tmux/tmux-fix.sh"
if ! grep -wq "$ALIASCMD" $HOME/.bashrc; then
	echo -e "# Added by tmux-config install.sh" >> $HOME/.bashrc
	echo -e "$ALIASCMD\n" >> $HOME/.bashrc
fi
chmod +x $HOME/.local/bin/tmux/tmux-fix.sh
source $HOME/.bashrc

chmod +x $HOME/.local/bin/tmux/tmux-fix.sh
bash $HOME/.local/bin/tmux/tmux-fix.sh

