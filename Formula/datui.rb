# Homebrew formula for datui. Placeholders are substituted by .github/workflows/publish-packages.yml
# when updating the tap: 0.5.0, https://github.com/derekwisong/datui/releases/download/v0.5.0/datui-v0.5.0-aarch64-apple-darwin.tar.gz, 3fd0519605bbfb1c8e22a74bbf24ceff3502452b731d16bdb784fa1933baee8f,
# https://github.com/derekwisong/datui/releases/download/v0.5.0/datui-v0.5.0-x86_64-apple-darwin.tar.gz, a7d37d2d8ffebdfa29482ddf4692612c466063651614958ff6d8e514034cf99f, and the URL_LINUX_*/SHA_LINUX_* pairs.
class Datui < Formula
# generated: desc
  desc "Explore tabular data in your terminal: Parquet, CSV, JSON and more"
# end generated: desc
  homepage "https://github.com/derekwisong/datui"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/derekwisong/datui/releases/download/v0.5.0/datui-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "3fd0519605bbfb1c8e22a74bbf24ceff3502452b731d16bdb784fa1933baee8f"
    end
    on_intel do
      url "https://github.com/derekwisong/datui/releases/download/v0.5.0/datui-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "a7d37d2d8ffebdfa29482ddf4692612c466063651614958ff6d8e514034cf99f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/derekwisong/datui/releases/download/v0.5.0/datui-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "11a4f39152b77b5bcabfcc03c472d26bca9566dd1c6835bb1d71acaf18b30f07"
    end
    on_intel do
      url "https://github.com/derekwisong/datui/releases/download/v0.5.0/datui-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "adbaa2e434a2364b1d4289bf2b4955543466c7030928d300379b3e3ff22fd8e4"
    end
  end

  def install
    bin.install "datui"
    # Archives from 0.4.0 carry man/manN/ and completions/; older ones a lone datui.1.
    if File.directory?("man")
      man1.install Dir["man/man1/*.1"]
      man5.install Dir["man/man5/*.5"]
      man7.install Dir["man/man7/*.7"]
      bash_completion.install "completions/datui.bash" => "datui"
      zsh_completion.install "completions/_datui"
      fish_completion.install "completions/datui.fish"
    else
      man1.install "datui.1"
    end
  end
end
