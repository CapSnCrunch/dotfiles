# Add `~/bin` to the `$PATH`
export PATH="$HOME/bin:$PATH";

# Load the shell dotfiles, and then some:
# * ~/.path can be used to extend `$PATH`.
for file in ~/.{path,aliases}; do
	[ -r "$file" ] && [ -f "$file" ] && source "$file";
done;