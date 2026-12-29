# config.nu
#
# Installed by:
$env.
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
$env.config.shell_integration.osc133 = false
$env.config.shell_integration.osc633 = false
$env.ZELLIJ_CONFIG_DIR = "C:\\Users\\tomma\\.config\\zellij"

$env.LS_COLORS = "di=01;34:ln=01;36:ex=01;32:ow=01;34:tw=01;34:st=01;34:su=01;31:sg=01;31"

# Git autocompletion, other found at https://github.com/nushell/nu_scripts/tree/main/custom-completions
source ./git-completions.nu

def root --env [] {
    mut dir = (pwd)

    loop {
        if ([
            ($dir | path join ".git"),
            ($dir | path join "package.json"),
            ($dir | path join "pyproject.toml")
            ($dir | path join "pom.xml")
        ] | any {|p| $p | path exists }) {
            cd $dir
            break
        }

        let parent = ($dir | path dirname)
        if $parent == $dir {
            print "Project's root not found"
            break
        }

        $dir = $parent
    }
}

def --env y [...args] {
	let tmp = (mktemp -t "yazi-cwd.XXXXXX")
	^yazi ...$args --cwd-file $tmp
	let cwd = (open $tmp)
	if $cwd != $env.PWD and ($cwd | path exists) {
		cd $cwd
	}
	rm -fp $tmp
}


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
alias vi = nvim

alias gs = git status
alias ga = git add 
alias gc = git commit
alias oracle = ssh -t oracleVps nu

def --env config-nu [] {
  cd ~\AppData\Roaming\nushell\
}
alias nudir = config-nu


source ~\catppuccin_mocha.nu 
oh-my-posh init nu --config 'catppuccin_mocha'
source ~/.zoxide.nu

# --- Neovim instances -------------------------------------------------------
# new: %LOCALAPPDATA%\nvim + nvim-data (default app name)
def --wrapped nvim-new [...args: string] { ^nvim ...$args }
# old: nvim.bak + nvim-data.bak (via junctions nvim-bak / nvim-bak-data)
def --wrapped nvim-old [...args: string] {
  with-env { NVIM_APPNAME: "nvim-bak" } { ^nvim ...$args }
}
alias vi-old = nvim-old
