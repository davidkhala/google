set -e
post-untar(){
    sudo chown root:root "$HOME/Downloads/Antigravity IDE/chrome-sandbox"
    sudo chmod 4755 "$HOME/Downloads/Antigravity IDE/chrome-sandbox"  
}
$@
