# LarpOS Crypto & Web3 Module
# Because every bloated distro needs blockchain integration
# (Brave is already installed, this is just the ecosystem)
{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # === Crypto Wallets ===
    # electrum       # Bitcoin wallet
    # monero-gui     # Monero wallet
    # monero-cli     # Monero CLI
    # electron-cash  # Bitcoin Cash wallet
    # wasabi-wallet  # Privacy Bitcoin wallet

    # === Blockchain Tools ===
    # geth           # Ethereum node (only 500GB of disk space needed!)
    # solc           # Solidity compiler
    # foundry        # Ethereum development toolkit (in Rust!)

    # === Mining (to offset the electricity cost of running LarpOS) ===
    # xmrig          # CPU miner (your CPU is already at 100% from bloatware)

    # === IPFS ===
    kubo             # IPFS node (decentralized storage for decentralized bloat)

    # === Web3 Development ===
    # hardhat        # Ethereum dev environment (via npm)
    # truffle        # another Ethereum dev environment (via npm)
    nodePackages.ganache # local Ethereum blockchain

    # Crypto price tracker that runs in your waybar
    # (so you can watch numbers go down while your bloatware loads)
  ];

  # Crypto-themed MOTD addition
  environment.etc."crypto-disclaimer.txt" = {
    text = ''
      LARPOS CRYPTO DISCLAIMER
      ========================

      LarpOS ships with crypto/web3 tools because:
      1. Brave browser has a built-in wallet
      2. Bloatware isn't complete without blockchain
      3. We needed something to use all that disk space

      LarpOS is NOT financial advice.
      LarpOS is barely even technical advice.

      Remember: Not your keys, not your coins.
      Also: Not your Nix store, not your... wait, it IS your Nix store.
      All 47GB of it.
    '';
  };
}
