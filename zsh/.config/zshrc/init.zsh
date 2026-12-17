# -----------------------------------------------------
# INIT
# -----------------------------------------------------

# -----------------------------------------------------
# Path
# -----------------------------------------------------
# Keep entries unique, so nested shells don't keep appending
typeset -U path PATH
path=(${path%/} ~/.cargo/bin ~/.local/bin ~/.local/stm32cube/bin)
