class Tablecli < Formula
  desc "Fast, portable terminal UI for browsing databases"
  homepage "https://github.com/tablecli/tablecli"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/tablecli/tablecli/releases/download/v0.1.0/tablecli-aarch64-apple-darwin.tar.xz"
      sha256 "e91ea293a3957e823c06947685a61eec09c83e75bb7805da5e046d21cb1733ed"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tablecli/tablecli/releases/download/v0.1.0/tablecli-x86_64-apple-darwin.tar.xz"
      sha256 "4a9d217d05bc093f1129681412be6df973375d486ba40771dcc7b0f4b02c7a17"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/tablecli/tablecli/releases/download/v0.1.0/tablecli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "543f191c0afe5c837655fded7d33929144d6ec9f68145809eac5b4ded1792325"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tablecli/tablecli/releases/download/v0.1.0/tablecli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c131d61ce8a6f10c6d6a207550ba6cbc72b9312147d15acae0042c7d1cd28ac7"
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
      bin.install "tablecli", "tablecli-duckdb"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "tablecli", "tablecli-duckdb"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "tablecli", "tablecli-duckdb"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "tablecli", "tablecli-duckdb"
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
