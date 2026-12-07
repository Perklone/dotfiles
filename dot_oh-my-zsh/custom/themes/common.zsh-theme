# https://github.com/jackharrisonsherlock/common

COMMON_PROMPT_SYMBOL="❯"
COMMON_COLORS_HOST_ME=green
COMMON_COLORS_CURRENT_DIR=blue
COMMON_COLORS_RETURN_STATUS_TRUE=magenta
COMMON_COLORS_RETURN_STATUS_FALSE=yellow
COMMON_COLORS_GIT_STATUS_DEFAULT=green
COMMON_COLORS_GIT_STATUS_STAGED=red
COMMON_COLORS_GIT_STATUS_UNSTAGED=yellow
COMMON_COLORS_BG_JOBS=yellow

PROMPT='$(common_host)$(common_current_dir)$(common_bg_jobs)$(common_return_status)'
RPROMPT='$(common_git_status)'
setopt promptsubst

# user@host, shown only over SSH or as another user
common_host() {
  local me
  if [[ -n $SSH_CONNECTION ]]; then
    me="%n@%m"
  elif [[ $LOGNAME != $USER ]]; then
    me="%n"
  fi
  [[ -n $me ]] && echo "%{$fg[$COMMON_COLORS_HOST_ME]%}$me%{$reset_color%}:"
}

common_current_dir() {
  echo -n "%{$fg[$COMMON_COLORS_CURRENT_DIR]%}%c "
}

common_return_status() {
  echo -n "%(?.%F{$COMMON_COLORS_RETURN_STATUS_TRUE}.%F{$COMMON_COLORS_RETURN_STATUS_FALSE})$COMMON_PROMPT_SYMBOL%f "
}

# Branch name, colored by staged > unstaged > clean
common_git_status() {
  local branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null)
  [[ -z $branch ]] && return
  local porcelain=$(git status --porcelain 2>/dev/null)
  local color=$COMMON_COLORS_GIT_STATUS_DEFAULT
  if grep -q '^[MADRCU]' <<< "$porcelain"; then
    color=$COMMON_COLORS_GIT_STATUS_STAGED
  elif grep -q '^[MADRCU? ][MADRCU?]' <<< "$porcelain"; then
    color=$COMMON_COLORS_GIT_STATUS_UNSTAGED
  fi
  echo -n "%F{$color}$branch%f"
}

common_bg_jobs() {
  echo -n "%{$fg[$COMMON_COLORS_BG_JOBS]%}%(1j.↓%j .)"
}
