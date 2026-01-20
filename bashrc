# gsettings reset org.gnome.desktop.input-sources xkb-options
# gsettings reset org.gnome.desktop.input-sources sources
gsettings set org.gnome.desktop.input-sources xkb-options "['caps:swapescape']"

export MANNCHRI_SCRIPTS_DIR="/home/mannchri/.mannchri"
#export MANNCHRI_SCRIPTS_DIR="/mnt/nvme2024/wind/chris/etc/what/s/scripts"
export MANNCHRI_ETC_DIR="/mnt/nvme2024/wind/chris/etc"
alias md="${MANNCHRI_SCRIPTS_DIR}/markday.sh"
alias mm="${MANNCHRI_SCRIPTS_DIR}/markmonth.sh"
alias md="${MANNCHRI_SCRIPTS_DIR}/markday.sh"
alias mm="${MANNCHRI_SCRIPTS_DIR}/markmonth.sh"
alias mountnvme2024="sudo mount /mnt/nvme2024/root; sudo mount /mnt/nvme2024/wind"
