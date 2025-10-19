
#!/bin/bash

# Script to set up a new Mac dev environment

# Dry-run mode
dry_run=false
if [ "$1" == "--dry-run" ]; then
  dry_run=true
  echo "Dry-run mode enabled."
fi

# Function to execute commands with dry-run support
execute() {
  if $dry_run; then
    echo "DRY-RUN: $@" 
  else
    echo "Executing: $@" 
    $@
    if [ $? -ne 0 ]; then
      echo "Error executing: $@"
      exit 1
    fi
  fi
}

# Install Homebrew
if ! command -v brew &> /dev/null;
then
  echo "Installing Homebrew..."
  execute /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
  echo "Homebrew already installed."
fi

# Update Homebrew
execute brew update

# Install common packages
packages=("git", "wget", "curl", "vim", "tmux", "zsh", "python3", "node", "npm")

echo "Installing common packages..."
for package in "${packages[@]}"
do
  execute brew install "$package"
done

echo "Setting zsh as default shell"
execute chsh -s $(which zsh)

echo "Setup complete!"
