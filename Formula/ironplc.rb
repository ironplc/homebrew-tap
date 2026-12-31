# Homebrew Formula for installing IronPLC Compiler on macOS or Linux.
#
# This file may be in one of two forms:
# * a template with variables that can be filled in at build time
# * the filled in template
#
# The template form has the following variables:
# * VERSION - the bare version number, such as 1.2.3
# * MACARMSHA256 - the SHA256 of the macOS archive for Apple Silicon
# * MACINTELSHA256 - the SHA256 of the macOS archive for Intel
# * LINUXARMSHA256 - the SHA256 of the Linux archive for ARM64
# * LINUXINTELSHA256 - the SHA256 of the Linux archive for x86_64
#
# `just publish` in the compiler directory fills in the template.
#
# The formula assumes releases are from the GitHub ironplc/ironplc repository
# and that releases are prefixed with "v".
class Ironplc < Formula
    version "0.267.0"
    desc "IronPLC Compiler"
    homepage "https://www.ironplc.com"
    license "MIT"
  
    # An Apple Silicon Mac runs the Intel binaries only when Rosetta 2 is
    # installed, so each processor gets the archive built for it.
    on_macos do
        on_arm do
            url "https://github.com/ironplc/ironplc/releases/download/v0.267.0/ironplcc-aarch64-macos.tar.gz"
            sha256 "520764e77e80351e7539fd577c3297064dc39e267d1f24ce2333e730dd3a3e34"
        end
        on_intel do
            url "https://github.com/ironplc/ironplc/releases/download/v0.267.0/ironplcc-x86_64-macos.tar.gz"
            sha256 "29a9f3b65a4d3db0c31073f3980a76ccfc27be7cc50154bc36a99fba3a98bf0e"
        end
    end
    on_linux do
        on_arm do
            url "https://github.com/ironplc/ironplc/releases/download/v0.267.0/ironplcc-aarch64-linux-musl.tar.gz"
            sha256 "fef88395ac73587517ae4f84753bc0b0046bf8f9ce9aa67884f6418cbd566e4e"
        end
        on_intel do
            url "https://github.com/ironplc/ironplc/releases/download/v0.267.0/ironplcc-x86_64-linux-musl.tar.gz"
            sha256 "bea3c5e4675bfe2eb9ee13764dcdfc92711a674dfe231249504aad6076f5d48b"
        end
    end
  
    def install
      # Keep the binaries and their runtime resources together in libexec, then
      # symlink the executables onto the PATH. The compiler reads its bundled
      # compatibility libraries from <exedir>/resources/libs at runtime, and
      # current_exe() resolves the bin symlink back to libexec -- so the
      # libraries must sit beside the real binaries here, not in bin.
      # The SBOM sits beside the binaries it describes.
      libexec.install "ironplcc", "ironplcvm", "ironplcmcp", "ironplcvmd", "resources", "bom.cdx.json"
      bin.install_symlink libexec/"ironplcc"
      bin.install_symlink libexec/"ironplcvm"
      bin.install_symlink libexec/"ironplcmcp"
      bin.install_symlink libexec/"ironplcvmd"
    end
  end
