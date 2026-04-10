# Variables
# This captures the directory where you typed 'just ...'

current_dir := invocation_directory()

# Download a file to the current terminal folder
[group('Download')]
get url:
    curl --location --progress-bar --remote-name --output-dir {{ current_dir }} {{ url }}

# Download and save with a specific name in the current folder
[group('Download')]
save url filename:
    curl --location --progress-bar -o {{ current_dir }}/{{ filename }} {{ url }}

# Download and extract directly into the current folder
[group('Download')]
extract url:
    curl -L {{ url }} | tar -xz -C {{ current_dir }}
