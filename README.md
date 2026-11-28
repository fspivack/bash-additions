# Bash Additions

A small collection of useful additions to source in your `.bashrc`. This script is dedicated to the public domain.

## Setup

Clone the repo with the following:
```bash
git clone https://github.com/fspivack/bash-additions.git
```

Now, put the following in your `.bashrc`

```bash
. "bash-additions/bash-additions.sh"
```

(Note: Replace `bash-additions/bash-additions.sh` with the actual path of the script on your machine.)

## Usage

### Aliases

We'll just do a quick run through of the aliases, as they're self-explanatory if you read the code and comments.

```bash
alias rm='rm -i'
alias mv='mv -i'
alias cp='cp -i'
```
This aliases `rm`, `mv` and `cp` to the interactive version of these commands. This means you will be asked to confirm when potentially overwriting a file or directory, or when attempting to remove one.

```bash
alias tidy='find . -name "*~" -type f -exec rm -i {} +'
```
This removes all files ending `~`, which are usually Emacs backup files. Of course, if you intend to have files ending `~` which are not backup files, you may not want to run this command.

If you have kept the alias `rm='rm -i'`, you will be asked for confirmation before each removal.

```bash
alias pipbasics='pip install ruff pytest mypy vermin'
alias pipcli='pip install platformdirs'
alias pipfull='pipbasics && pipcli'
```
This pip installs some useful, commonly-needed packages.

```bash
alias depbasics='uv add --dev ruff pytest mypy vermin'
alias depcli='uv add platformdirs'
alias depfull='depbasics && depcli'
```
This installs the same packages, but using uv. Note that packages needed only for development are installed as development dependencies.

```bash
alias whatgit='find . -type d -name ".git" | sed -e "s/^\.\///" -e "s/\/.git$//"'
```
This finds all git repositories nested under your current directory.

### Functions

- **`gitcommit`:** This wraps `git commit -m`. If your message (the argument to this function) is 50 characters or shorter, it runs `git commit -m <your_message>`.

    If your message is longer, it just runs `git commit`, so a text editor is opened with the commit message file.

    The purpose of this function is to avoid having to count characters in your commit message by hand.

- **`chprompt`**: This toggles between the usual prompt and that usual prompt plus a newline in the terminal. The purpose of this is in case, for example, you have a prompt which includes the path of the current directory. Being in a heavily nested directory is therefore quite awkward without the added newline.

- **`cpgignore`:** This function copies a sample `.gitignore` to the current directory. You have to first have a sample `.gitignore` in the directory `${XDG_DATA_HOME}/gignore`, if `$XDG_DATA_HOME` is set, and `$HOME/.local/share/gignore` otherwise.

    To print a sample `.gitignore` so that it can be used in this way, see below.

    Run this function without an argument to print the `all` template. To print a specific template, use its name as the argument to this function.

- **`writegignore`:** Write a sample `.gitignore` file to the location specified above. Without an argument, it prints the sample given in the function to the file `all`. If you provide a file name as an argument, it copies that file to the relevant location under the same name as the argument. To print that file (let's call it `test`) to the current directory as `.gitignore`, type `cpgignore test`.

    You can also pipe in file contents to `writegignore`, but you would also have to specify the file name you want it to have.


