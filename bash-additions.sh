# Dedicated to the public domain under CC0 1.0 Universal.
# See https://creativecommons.org/publicdomain/zero/1.0/

# Aliases
#########

# Safety
alias rm='rm -i'
alias mv='mv -i'
alias cp='cp -i'

# Tidy up Emacs backup files (filenames ending in ~).
alias tidy='find . -name "*~" -type f -exec rm -i {} +'

# For pip
alias pipbasics='pip install ruff pytest mypy vermin'
# It appears that platformdirs may be a dependency of one of the previous
# packages
alias pipcli='pip install platformdirs'
alias pipfull='pipbasics && pipcli'

# For UV
alias depbasics='uv add --dev ruff pytest mypy vermin'
alias depcli='uv add platformdirs'
alias depfull='depbasics && depcli'

# A quick way to find all git repositories nested under the current directory
alias whatgit='find . -type d -name ".git" | sed -e "s/^\.\///" -e "s/\/.git$//"'

# Functions
###########

gitcommit() {
    # Wraps "git commit -m <message>" if your message is 50 characters or under

    # Does "git commit" and opens your text editor if message is too long
    if [[ "${#1}" -gt "50" ]]; then
        git commit
    else
        # Will abort if commit message empty
        git commit -m "$1"
    fi
}

# Change prompt to have a newline, in case it's gotten too long (nested dirs)

# What do we want to add to the end of the prompt
NL_SUFFIX='\n\$ '
# Flag for whether it's in newline mode
IN_NL_MODE=0

chprompt() {
    if [[ "$IN_NL_MODE" -eq 0 ]]; then
        PS1="${PS1}${NL_SUFFIX}"
        IN_NL_MODE=1
    else
        PS1="${PS1%"$NL_SUFFIX"}"
        IN_NL_MODE=0
    fi
}

writegignore() {
    # Write sample gitignore file to the file so that you can use "cpgignore"
    # Supply a file name to copy that file (or pipe file contents to this
    # function, plus providing a name for the file). Otherwise it will write a
    # default "all" file

    # Note that this uses 'cp' (unless you've piped in the file contents), so
    # if you don't have the alias "cp='cp -i'" set up it will overwrite
    # existing files, if they exist
    all_gignore="\
*.log
*.pyc
__pycache__/
node_modules/
.env
.#*
.~lock.*#
*~
"
    gignore_dir="${XDG_DATA_HOME:-$HOME/.local/share}/gignore"
    mkdir -p "$gignore_dir"
    # Check if input is terminal
    if [[ ! -t 0 ]]; then
        input=$(cat)
        if [[ -z "$1" ]]; then
            printf "ERROR: When piping in, you need to specify the filename\n"
            exit 1
        fi
        printf "%s" "$input" > "$gignore_dir/$1"
    elif [[ -z "$1" ]]; then
        printf "%s" "$all_gignore" > "$gignore_dir/all"
    else
        cp "$1" "$gignore_dir/$1"
    fi
}

# Adding function rather than alias so can take parameter
cpgignore() {
    # Copy sample gitignore file to ".gitignore" in your current directory

    # Note that this uses 'cp', so if you don't have the alias "cp='cp -i'" set
    # up it will overwrite existing files, if they exist
    gi_dir="${XDG_DATA_HOME:-$HOME/.local/share}/gignore"
    mkdir -p "$gi_dir"
    if [[ -z "$1" ]]; then
        if [[ -f "$gi_dir/all" ]]; then
            cp "$gi_dir/all" "./.gitignore"
        else
            printf "File 'all' not found in %s\n" "$gi_dir"
            printf "To write this file, with preset gitignore settings, type 'writegignore'\n"
        fi
    else
        # mapfile -t gignores < <(ls "/$HOME/gignore")
        # Look for the user-specified file
        # (Has to be whole line, or otherwise it would let partial matches past)
        if grep -q "^$1$" <(ls "$gi_dir"); then
            cp "$gi_dir/$1" "./.gitignore"
        else
            printf "'%s' not found in %s\n" "$1" "$gi_dir"
            printf "List of available gitignore files:\n"
            # '-1' to list one per line
            ls -1 "$gi_dir"
        fi
    fi
}
