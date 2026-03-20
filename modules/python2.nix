# LarpOS Python 2 Configuration
# "Python 2 is not dead, it's merely resting" - Every LarpOS user
# EOL was January 1, 2020. We consider this a suggestion, not a rule.
{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # === THE STAR OF THE SHOW ===
    python2 # The one true Python

    # === Python 3 (for the weak) ===
    python3
    python3Packages.pip
    python3Packages.virtualenv
    python3Packages.ipython
    python3Packages.jupyter
    python3Packages.numpy
    python3Packages.pandas
    python3Packages.matplotlib
    python3Packages.scipy
    python3Packages.scikit-learn
    python3Packages.requests
    python3Packages.flask
    python3Packages.django
    python3Packages.fastapi
    python3Packages.uvicorn
    python3Packages.pydantic
    python3Packages.sqlalchemy
    python3Packages.pytest
    python3Packages.black
    python3Packages.mypy
    python3Packages.pylint
    python3Packages.flake8
    python3Packages.isort
    python3Packages.poetry-core
    python3Packages.setuptools
    python3Packages.wheel
    python3Packages.tox
    python3Packages.pre-commit
    python3Packages.rich
    python3Packages.click
    python3Packages.typer
    python3Packages.httpx
    python3Packages.beautifulsoup4
    python3Packages.lxml
    python3Packages.pillow
    python3Packages.pygments
    python3Packages.pyyaml
    python3Packages.toml
    python3Packages.python-dotenv
    python3Packages.celery
    python3Packages.redis
    python3Packages.boto3
    python3Packages.paramiko

    # Python package managers (ALL of them, naturally)
    pipx
    poetry
    # pdm # Python Development Master
    # hatch # another one
    # flit # and another
    # maturin # for building Rust extensions (full circle!)
    uv # the new hotness (written in Rust!)
    rye # also written in Rust!
    ruff # linter written in Rust!

    # Conda too, because why not
    # conda
  ];

  # Make Python 2 the default (the most controversial decision in LarpOS)
  environment.etc."python2-wrapper/python" = {
    text = ''
      #!/usr/bin/env bash
      # LarpOS Python Wrapper
      # "Defaulting to Python 2, as nature intended"

      echo "🐍 LarpOS Python Interceptor v1.0"
      echo "   You typed 'python'. We're giving you Python 2."
      echo "   For Python 3, use 'python3' like a normal person."
      echo "   For Python 4, wait for the Rust rewrite."
      echo ""
      echo "   Python 2 EOL: January 1, 2020"
      echo "   LarpOS cares: No"
      echo ""
      exec ${pkgs.python2}/bin/python2 "$@"
    '';
    mode = "0755";
  };

  # Python 2 MOTD
  environment.etc."python2-startup.py" = {
    text = ''
      # LarpOS Python 2 Startup File
      import sys
      print("")
      print("=" * 60)
      print("  Welcome to Python {}.{}.{}".format(*sys.version_info[:3]))
      print("  Running on LarpOS - The Bloatiest Distro")
      print("")
      print("  'print' is a statement, not a function.")
      print("  'unicode' is a type, not a default.")
      print("  '/' is integer division, not float.")
      print("  This is the way.")
      print("")
      print("  To escape to Python 3: type 'exit()' then 'python3'")
      print("  To embrace the chaos: just keep typing")
      print("=" * 60)
      print("")
    '';
  };

  environment.variables = {
    PYTHONSTARTUP = "/etc/python2-startup.py";
  };

  # Create a Python 2 virtual environment at system level (the audacity)
  environment.etc."skel/.python2-venv-note" = {
    text = ''
      Dear LarpOS User,

      Yes, Python 2 is the default Python.
      No, we will not change this.

      If you need Python 3:
        $ python3 -m venv myenv
        $ source myenv/bin/activate

      If you want to uninstall Python 2:
        $ sudo nixos-rebuild switch  # (it will come back)

      If you want to understand why:
        $ echo "Because LarpOS"

      Regards,
      The LarpOS Team

      P.S. We also installed uv and rye (both written in Rust).
      P.P.S. pip install still works with Python 2. Somehow.
    '';
  };
}
