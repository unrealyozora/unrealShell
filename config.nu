# config.nu
#
# Installed by:
# version = "0.111.0"
#
# This file is used to override default Nushell settings, define
# (or import) custom commands, or run any other startup tasks.
# See https://www.nushell.sh/book/configuration.html
#
# Nushell sets "sensible defaults" for most configuration settings, 
# so your `config.nu` only needs to override these defaults if desired.
#
# You can open this file in your default editor using:
#     config nu
#
# You can also pretty-print and page through the documentation for configuration
# options using:
#     config nu --doc | nu-highlight | less -R

$env.config.buffer_editor = "nvim"
$env.config.edit_mode = 'vi'

source ~/AppData/Roaming/nushell/mise.nu

def dev --env [] {
  cd ~\Dev\ 
}

def home --env [] {
  cd ~
}

def vimconf --env [] {
  cd ~\AppData\Local\nvim\
  nvim . 
}

def wt-tab [] {
  let cwd = (pwd)
  ^wt new-tab -d $cwd
}
alias t = wt-tab

def wt-dev-tab [] {
  let cwd = (pwd)
  ^wt new-tab -d $cwd -p "VSPowerShell" 
}
alias dt = wt-dev-tab

def --env config-nu [] {
  cd ~\AppData\Roaming\nushell\
}
alias nudir = config-nu

source ~\catppuccin_mocha.nu 
oh-my-posh init nu --config 'catppuccin_mocha'
