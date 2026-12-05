{
  pkgs,
  inputs,
  ...
}: {
  home.packages = with pkgs; [
    eza # better ls
    bat # better cat
    tldr # better man
    fzf # used by kubectx, notes
    wl-clipboard # clipboard
    alejandra # format nix files
    unzip
    tree
    tmux
    python3
    hledger
    immich-cli

    # GUI apps
    pcmanfm # file manager
    xarchiver # extract archives in pcmanfm
    discord
    spotify
    obsidian
    obs-studio # For screen recording
    smplayer
    mpv # dependency for smplayer
    loupe # Image viewer
    evince # PDF viewer
    jellyfin-media-player
    calibre
    picard
    gimp
    code-cursor # Ai editor
    cursor-cli # Cli for cursor.com
    mullvad-vpn
    feishin # jellyfin client
    moonlight-qt # Game streaming client
    firefox

    # Other apps
    restic # for backup
    dig
    btop # Better htop
    nvtopPackages.amd
    vlc
    postgresql
    rclone
    hugo
    imagemagick
    # video transcoding
    jellyfin-media-player
    protonmail-desktop

    # programming
    go
    docker-compose
    ripgrep
    jq
    ansible
    kubeseal
    httpie
    terraform
    vault
    coder
    just
    rustup
    nodejs_22
    yarn
    devenv
    mongosh
    monero-gui
    firebase-tools
  ];
}
