# LarpOS Age Verification System
# 100% legitimate and definitely not fake age verification
# Required by LarpOS Terms of Service (which don't exist)
{ config, lib, pkgs, ... }:

let
  # The age verification GUI application
  age-verify-script = pkgs.writeShellScriptBin "larpos-age-verify" ''
    #!/usr/bin/env bash

    # LarpOS Age Verification System v4.2.0
    # This is a VERY SERIOUS and LEGALLY BINDING verification process
    # (it's not)

    export DISPLAY=''${DISPLAY:-:0}
    export WAYLAND_DISPLAY=''${WAYLAND_DISPLAY:-wayland-0}

    # Check if already verified this session
    if [ -f "/tmp/.larpos-age-verified" ]; then
      exit 0
    fi

    # Try to use zenity (GTK dialog) or kdialog (KDE dialog) or whiptail (terminal)
    if command -v zenity &> /dev/null; then
      DIALOG="zenity"
    elif command -v kdialog &> /dev/null; then
      DIALOG="kdialog"
    else
      DIALOG="terminal"
    fi

    show_welcome() {
      if [ "$DIALOG" = "zenity" ]; then
        zenity --info --title="🔒 LarpOS Age Verification System 🔒" \
          --text="<b>Welcome to LarpOS!</b>\n\nBefore you can access the most bloated Linux distribution ever created, we need to verify your age.\n\n<b>This is required because:</b>\n• The amount of bloatware may be unsuitable for minors\n• Python 2 usage requires mature judgment\n• Snap packages contain content that may disturb some viewers\n• Our advertisement system is very aggressive\n• The VSCode extension count may cause existential dread\n\n<b>This verification is 100% real and definitely not fake.</b>\n\nClick OK to proceed." \
          --width=500 --height=400 2>/dev/null
      else
        echo ""
        echo "╔══════════════════════════════════════════════════════════════╗"
        echo "║          🔒 LarpOS Age Verification System 🔒               ║"
        echo "╠══════════════════════════════════════════════════════════════╣"
        echo "║                                                              ║"
        echo "║  Before accessing LarpOS, we must verify your age.          ║"
        echo "║                                                              ║"
        echo "║  This is required because:                                   ║"
        echo "║  • Bloatware levels may be unsuitable for minors            ║"
        echo "║  • Python 2 requires mature judgment                        ║"
        echo "║  • Snap packages may disturb some viewers                   ║"
        echo "║  • Our ad system is very aggressive                         ║"
        echo "║  • 500+ VSCode extensions cause existential dread           ║"
        echo "║                                                              ║"
        echo "║  This verification is 100% real and not fake at all.        ║"
        echo "║                                                              ║"
        echo "╚══════════════════════════════════════════════════════════════╝"
        echo ""
        read -p "Press Enter to proceed... "
      fi
    }

    ask_age() {
      if [ "$DIALOG" = "zenity" ]; then
        AGE=$(zenity --entry --title="🔒 Age Verification - Step 1 of 7" \
          --text="Please enter your age:\n\n(Note: Any age 18 or above will be accepted.\nAny age below 18 will ALSO be accepted.\nWe're not actually checking.)" \
          --entry-text="21" --width=400 2>/dev/null)

        if [ -z "$AGE" ]; then
          AGE=21
        fi
      else
        echo ""
        echo "Step 1 of 7: Enter your age"
        echo "(Any number works. We believe you.)"
        read -p "Age: " AGE
        AGE=''${AGE:-21}
      fi
    }

    ask_birthday() {
      if [ "$DIALOG" = "zenity" ]; then
        BDAY=$(zenity --calendar --title="🔒 Age Verification - Step 2 of 7" \
          --text="Select your birthday:\n(We will not verify this in any way)" \
          --width=400 2>/dev/null)
      else
        echo ""
        echo "Step 2 of 7: Enter your birthday"
        echo "(We will not verify this in any way)"
        read -p "Birthday (MM/DD/YYYY): " BDAY
        BDAY=''${BDAY:-"01/01/2000"}
      fi
    }

    ask_captcha() {
      if [ "$DIALOG" = "zenity" ]; then
        CAPTCHA=$(zenity --entry --title="🔒 Age Verification - Step 3 of 7" \
          --text="CAPTCHA: Please type 'I am old enough to use LarpOS'\n\n(Or literally anything else. We don't check.)" \
          --width=500 2>/dev/null)
      else
        echo ""
        echo "Step 3 of 7: CAPTCHA"
        echo "Please type 'I am old enough to use LarpOS'"
        echo "(Or literally anything else. We don't check.)"
        read -p "> " CAPTCHA
      fi
    }

    ask_terms() {
      if [ "$DIALOG" = "zenity" ]; then
        zenity --text-info --title="🔒 Age Verification - Step 4 of 7: Terms of Service" \
          --filename=<(cat << 'TERMS'
    LARPOS TERMS OF SERVICE
    =======================
    Version 0.0.1-alpha-rc1-beta-nightly

    1. ACCEPTANCE
    By using LarpOS, you accept that your disk space
    is no longer your own. The Nix store consumes all.

    2. BLOATWARE CLAUSE
    You acknowledge that LarpOS ships with approximately
    3,000 packages, many of which are redundant copies
    installed via Nix, Snap, AND Flatpak simultaneously.
    This is a feature, not a bug.

    3. PYTHON 2 AGREEMENT
    You agree that Python 2 is the default Python and
    you will not file bug reports about this.

    4. BROWSER POLICY
    You acknowledge that 15+ browsers are installed
    and you will try each one at least once.

    5. RUST REWRITE CLAUSE
    You understand that all coreutils have been replaced
    with Rust alternatives. Your 'ls' is now 'eza'.
    Your 'cat' is now 'bat'. There is no going back.

    6. ADVERTISEMENT POLICY
    You consent to receiving periodic advertisements
    during your LarpOS experience. These are important
    and definitely not annoying.

    7. SNAP AGREEMENT
    You acknowledge that Snap is the package manager.
    Yes, alongside Nix. Yes, alongside Flatpak.
    No, we will not explain why.

    8. FISH SHELL AGREEMENT
    You agree that Fish is the default shell.
    Bash is still available for the weak.

    9. S6 SUPERVISION
    You acknowledge that S6 runs alongside systemd
    because one init system is never enough.

    10. PRIVACY POLICY
    LarpOS telemetry collects the following:
    - Nothing (we're too busy being bloated to spy)

    11. DATA RETENTION
    Your data is stored on a btrfs filesystem with
    compression enabled. It will exist forever because
    deleting things from the Nix store is hard.

    12. LIMITATION OF LIABILITY
    LarpOS is not responsible for:
    - Your electricity bill
    - Your SSD's shortened lifespan
    - Your mental health after using snap on NixOS
    - The heat output of your device
    - Any and all consequences

    13. GOVERNING LAW
    These terms are governed by the laws of
    /dev/null, jurisdiction: localhost

    14. CONTACT
    For questions, concerns, or emotional support:
    claude-code "help me understand my life choices"

    By clicking "I Agree" you agree to all of the above,
    plus anything we might add later.
    Plus some things we haven't thought of yet.
    Plus the concept of bloatware in general.
    TERMS
    ) --checkbox="I have read and agree to these totally real terms" \
          --width=600 --height=500 2>/dev/null
      else
        echo ""
        echo "Step 4 of 7: Terms of Service"
        echo "================================"
        echo "(Scroll up to read 14 clauses of legally binding nonsense)"
        echo ""
        echo "TL;DR: LarpOS is bloated and that's a feature."
        echo ""
        read -p "Do you agree? (y/n, but both mean yes): " AGREE
      fi
    }

    ask_favorite_browser() {
      if [ "$DIALOG" = "zenity" ]; then
        BROWSER=$(zenity --list --title="🔒 Age Verification - Step 5 of 7" \
          --text="Select your favorite browser:\n(All of them are installed regardless)" \
          --column="Browser" --column="Description" \
          "Opera GX" "The gaming browser" \
          "Brave" "The crypto browser" \
          "Edge" "The Microsoft browser" \
          "Firefox" "The people's browser" \
          "Chrome" "The Google browser" \
          "All of them" "The LarpOS answer" \
          --width=500 --height=400 2>/dev/null)
      else
        echo ""
        echo "Step 5 of 7: Select your favorite browser"
        echo "1) Opera GX  2) Brave  3) Edge  4) Firefox  5) Chrome  6) All of them"
        echo "(Correct answer: 6. All others are also accepted.)"
        read -p "Choice: " BROWSER_CHOICE
      fi
    }

    ask_rust_opinion() {
      if [ "$DIALOG" = "zenity" ]; then
        zenity --question --title="🔒 Age Verification - Step 6 of 7" \
          --text="Do you believe that every program should be rewritten in Rust?\n\n(Hint: The correct answer is 'Yes')" \
          --ok-label="Yes, absolutely" \
          --cancel-label="Also yes" \
          --width=400 2>/dev/null
      else
        echo ""
        echo "Step 6 of 7: Do you believe every program should be rewritten in Rust?"
        echo "1) Yes, absolutely"
        echo "2) Also yes"
        read -p "Choice: " RUST_CHOICE
      fi
    }

    verification_complete() {
      if [ "$DIALOG" = "zenity" ]; then
        zenity --info --title="✅ Age Verification Complete!" \
          --text="<b>Congratulations!</b>\n\nYou have been verified as:\n\n🎂 Age: $AGE (we believe you)\n🔒 Status: VERIFIED\n📋 Terms: Accepted\n🌐 Favorite Browser: All of them\n🦀 Rust Enthusiast: Yes\n📦 Package Managers: ALL OF THEM\n\n<b>You may now enjoy LarpOS in all its bloated glory.</b>\n\nYour verification token:\n<tt>$(head -c 32 /dev/urandom | base64 | tr -d '/+=')</tt>\n\n(This token does nothing. It just looks official.)\n\n<i>This age verification was brought to you by LarpOS™\nand our sponsors: NordVPN, Raid Shadow Legends,\nand the mass of our Nix store closure.</i>" \
          --width=500 --height=450 2>/dev/null
      else
        TOKEN=$(head -c 32 /dev/urandom | base64 | tr -d '/+=')
        echo ""
        echo "╔══════════════════════════════════════════════════════════════╗"
        echo "║            ✅ Age Verification Complete! ✅                  ║"
        echo "╠══════════════════════════════════════════════════════════════╣"
        echo "║                                                              ║"
        echo "║  Age: $AGE (we believe you)                                  "
        echo "║  Status: VERIFIED                                            ║"
        echo "║  Terms: Accepted                                             ║"
        echo "║  Browser: All of them                                        ║"
        echo "║  Rust Enthusiast: Yes                                        ║"
        echo "║                                                              ║"
        echo "║  Verification Token: $TOKEN"
        echo "║  (This token does nothing)                                   ║"
        echo "║                                                              ║"
        echo "║  You may now enjoy LarpOS!                                   ║"
        echo "║                                                              ║"
        echo "║  Sponsored by: NordVPN, Raid Shadow Legends,                ║"
        echo "║  and the mass of our Nix store.                              ║"
        echo "╚══════════════════════════════════════════════════════════════╝"
      fi

      # Mark as verified
      echo "verified" > /tmp/.larpos-age-verified
      echo "$(date -Iseconds)" >> /tmp/.larpos-age-verified
      echo "age=$AGE" >> /tmp/.larpos-age-verified
      echo "token=$TOKEN" >> /tmp/.larpos-age-verified
    }

    # Run the verification gauntlet
    show_welcome
    ask_age
    ask_birthday
    ask_captcha
    ask_terms
    ask_favorite_browser
    ask_rust_opinion
    verification_complete
  '';

  # Step 7 is implicit: surviving the process
in
{
  environment.systemPackages = [
    age-verify-script
    pkgs.zenity    # for the GUI dialogs
    pkgs.kdialog   # backup GUI dialogs
    pkgs.whiptail  # terminal fallback
  ];

  # Run age verification on login
  environment.etc."xdg/autostart/larpos-age-verify.desktop" = {
    text = ''
      [Desktop Entry]
      Name=LarpOS Age Verification
      Comment=Very real and not at all fake age verification
      Exec=larpos-age-verify
      Terminal=false
      Type=Application
      X-GNOME-Autostart-enabled=true
      X-LarpOS-Required=true
      NoDisplay=true
    '';
  };

  # PAM module to show age verification reminder on terminal login
  security.pam.services.login.text = lib.mkDefault ''
    # LarpOS Age Verification PAM Module
    # (not actually a PAM module, just a message)
    auth required pam_unix.so
    auth optional pam_exec.so /run/current-system/sw/bin/larpos-age-verify
  '';
}
