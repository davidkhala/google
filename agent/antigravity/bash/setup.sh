set -e
untar() {
	tar -xzf "$HOME/Downloads/Antigravity IDE.tar.gz" -C "$HOME/Downloads/"
	if [ -d "$HOME/Downloads/Antigravity_IDE" ]; then
		rm -rf "$HOME/Downloads/Antigravity_IDE"
	fi
	mv "$HOME/Downloads/Antigravity IDE" "$HOME/Downloads/Antigravity_IDE" # rename to avoid space in dir name
	sudo chown root:root "$HOME/Downloads/Antigravity_IDE/chrome-sandbox"
	sudo chmod 4755 "$HOME/Downloads/Antigravity_IDE/chrome-sandbox"
}
run() {
	$HOME/Downloads/Antigravity_IDE/antigravity-ide
}
$@
