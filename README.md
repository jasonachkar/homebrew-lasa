# LASA packages

Generated Linux AMD64/ARM64, macOS (Apple Silicon), and Windows (amd64) packages from [jasonachkar/lasa](https://github.com/jasonachkar/lasa).
Universal installer: https://lasa.secureobs.com/install.sh (Linux and macOS); install.ps1 (Windows).
APT repository: https://lasa.secureobs.com/apt (suite stable, component main).
RPM repository: https://lasa.secureobs.com/rpm/ (x86_64, aarch64).
Arch repository: https://lasa.secureobs.com/arch/ (x86_64, aarch64).
Alpine repository: https://lasa.secureobs.com/alpine/ (x86_64, aarch64).
Homebrew tap: jasonachkar/lasa (Linux and macOS/Apple Silicon; `brew install jasonachkar/lasa/lasa`).
Signing key fingerprint: 93C97405D749DF2D46D803DD5A6DF1D212A34CA4.
Run install.sh on supported Linux distributions or macOS, or use this repository as a Homebrew tap.
LASA requires Linux openat2 support on Linux hosts. macOS native scanning covers Apple Silicon
only (Intel is out of Apple's own support window). Windows native scanning exists but with
narrower collector coverage than Linux and macOS as of this writing -- see
docs/maintainer/windows-completion-ledger.md in the source repository for exactly what is and
is not collected.
Installing the package does not start a service or perform a scan.
