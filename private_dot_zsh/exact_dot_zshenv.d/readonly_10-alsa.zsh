# The alsa-lib in Nix looks for plugins inside its own store path, which has none,
# so anything linked against it (spotify_player) cannot load the PipeWire PCM
# plugin and its audio thread dies. Point ALSA at the distro plugin directory.
if [[ -d /usr/lib64/alsa-lib ]]; then
    export ALSA_PLUGIN_DIR=/usr/lib64/alsa-lib
fi
