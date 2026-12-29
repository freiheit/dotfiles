# The 13th Age sheets live in Google Drive with their .git kept outside it.
git() {
    if [[ "$(pwd -P)/" == "/var/home/eric/GoogleDrive/13thAge 2E Character Sheets/"* && "$1" != -C ]]; then
        GIT_DIR="$HOME/Code/13th-age-character-sheets/.git" command git "$@"
    else
        command git "$@"
    fi
}
