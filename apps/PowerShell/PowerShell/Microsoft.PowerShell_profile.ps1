# ----------------------
# Aliases
# ----------------------

# PowerShell-equivalent of bash's `which`.
function which ($Name) { (Get-Command $Name).Source }
function which2 ($Name) {
    (Get-Command $Name -CommandType Application, ExternalScript).Path | Select-Object -First 1
}


# ----------------------
# Chocolatey
# ----------------------
# See https://ch0.co/tab-completion for details.

$ChocolateyProfile = "$env:ChocolateyInstall\helpers\chocolateyProfile.psm1"

if (Test-Path($ChocolateyProfile)) {
	Import-Module "$ChocolateyProfile"
}


# ----------------------
# Scoop
# ----------------------

#Import-Module 'C:\Users\BK\scoop\apps\scoop\current\supporting\completion\Scoop-Completion.psd1' -ErrorAction SilentlyContinue

$ScoopCompletion = "$Env:UserProfile\scoop\modules\scoop-completion"
if (Test-Path($ScoopCompletion)) { Import-Module "$ScoopCompletion" }


# ----------------------
# FNM
# ----------------------
# https://github.com/Schniz/fnm

fnm env --use-on-cd --shell powershell | Out-String | Invoke-Expression


# ----------------------
# User scripts
# ----------------------

$MyScripts = "$env:UserProfile\Documents\PowerShell\Scripts"

$caddy = "$MyScripts\caddy_completion.ps1"
if (Test-Path($caddy)) { . $caddy }

#$volta = "$MyScripts\volta_completion.ps1"
#if (Test-Path($volta)) { . $volta }

$ripgrep = "$MyScripts\ripgrep_completion.ps1"
if (Test-Path($ripgrep)) { . $ripgrep }

$roadrunner = "$MyScripts\roadrunner_completion.ps1"
if (Test-Path($roadrunner)) { . $roadrunner }


# ----------------------
# PsFzf integration
# ----------------------

$PsFzfPath = "$env:UserProfile\scoop\modules\PSFzf\PSFzf.psm1"
if (Test-Path($PsFzfPath)) {
	# replace 'Ctrl+t' and 'Ctrl+r' with your preferred bindings:
	Set-PsFzfOption -PSReadlineChordProvider 'Ctrl+t' -PSReadlineChordReverseHistory 'Ctrl+r'
}


# ----------------------
# Zoxide
# https://github.com/ajeetdsouza/zoxide
# ----------------------

Invoke-Expression (& { (zoxide init powershell | Out-String) })
