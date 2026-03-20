# LarpOS AI Assistants Module
# Because one AI assistant (Claude Code) isn't enough
# Install ALL the AI tools for maximum intelligence
{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # === AI/ML Frameworks ===
    # (Python packages are in python2.nix, these are system-level)

    # === Local AI ===
    ollama           # run LLMs locally (your RAM is already gone anyway)
    # llama-cpp      # LLM inference in C++
    # vllm           # high-throughput LLM serving
    # text-generation-webui # web UI for LLMs

    # === AI-Powered CLI Tools ===
    # aichat         # AI chat in terminal
    # shell-gpt      # ChatGPT in your shell
    # mods           # AI for the command line (by Charm)

    # === Image Generation ===
    # stable-diffusion-webui # local Stable Diffusion
    # (needs a 4090 minimum, which LarpOS requires anyway)

    # === Voice ===
    # whisper-cpp    # speech-to-text

    # === GPU/CUDA ===
    # cudaPackages.cudatoolkit  # NVIDIA CUDA
    # cudaPackages.cudnn        # cuDNN
    # nvidia-docker            # GPU containers
    rocmPackages.rocm-core    # AMD ROCm (support BOTH GPU vendors)

    # === Data Science ===
    # jupyter        # (via Python packages)
    # dvc            # data version control
    # mlflow         # ML experiment tracking
  ];

  # Ollama service (local AI running 24/7)
  services.ollama = {
    enable = true;
    # acceleration = "cuda"; # or "rocm"
  };

  # AI assistant integrations
  environment.etc."larpos-ai-guide.txt" = {
    text = ''
      LARPOS AI INTEGRATION GUIDE
      ============================

      LarpOS ships with the following AI capabilities:

      1. Claude Code (Primary)
         $ claude-code .
         Use this to manage your 47 configuration files.

      2. GitHub Copilot (VSCode)
         Already configured in your 500-extension VSCode.

      3. Ollama (Local LLMs)
         $ ollama run llama3
         Run AI locally! Uses only 16GB of your 128GB RAM.

      4. Multiple AI VSCode Extensions
         - GitHub Copilot
         - Copilot Chat
         - Continue
         - Codeium
         - Tabnine
         - Supermaven
         - Sourcegraph Cody
         - BlackBox AI

      That's 8 AI assistants in VSCode alone.
      Plus Claude Code in the terminal.
      Plus Ollama for local inference.

      Your code is being written by at least 10 AIs simultaneously.
      Congratulations. You are now a prompt engineer.
    '';
  };
}
