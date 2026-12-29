$env.ZELLIJ_CONFIG_DIR = "C:\\Users\\tomma\\.config\\zellij"

def --env vimconf [] {
  cd ~\AppData\Local\nvim\
}

def --env config-nu [] {
    cd ~\AppData\Roaming\nushell\
}

source ~/.zoxide.nu
