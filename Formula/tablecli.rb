class Tablecli < Formula
  desc "Fast, portable terminal UI for browsing databases"
  homepage "https://github.com/tablecli/tablecli"
  version "0.3.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/tablecli/tablecli/releases/download/v0.3.3/tablecli-aarch64-apple-darwin.tar.xz"
      sha256 "fa6f13cfa92ff8160e9bae7c7ce97fe34ae62e1bc89715873f681df45285e478"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tablecli/tablecli/releases/download/v0.3.3/tablecli-x86_64-apple-darwin.tar.xz"
      sha256 "a5c0695b6849db09f1f74164b1005f322a3228fb635ccaa5c989134fa31f6785"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/tablecli/tablecli/releases/download/v0.3.3/tablecli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0873b51d9e695cd53a54a3b9a7dcabb684a41074ca8bbdcd6690eaaeef62d03f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tablecli/tablecli/releases/download/v0.3.3/tablecli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "438ffcd3f2dcbe38960cf3c8fc3b7294d170e79470dec39220f9df408fbd930b"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "tablecli", "tablecli-duckdb", "tablecli-mongodb"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "tablecli", "tablecli-duckdb", "tablecli-mongodb"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "tablecli", "tablecli-duckdb", "tablecli-mongodb"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "tablecli", "tablecli-duckdb", "tablecli-mongodb"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
