class Tablecli < Formula
  desc "Fast, portable terminal UI for browsing databases"
  homepage "https://github.com/tablecli/tablecli"
  version "0.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/tablecli/tablecli/releases/download/v0.3.1/tablecli-aarch64-apple-darwin.tar.xz"
      sha256 "b83d1cc9320ccb425ea6e2ad4ef9c85c2d5f55635553c2407d8701fe22247455"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tablecli/tablecli/releases/download/v0.3.1/tablecli-x86_64-apple-darwin.tar.xz"
      sha256 "e91c6a0da24ca368d294bf7f3ae8ed3149ec85a2234788f5219babe1079d57a6"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/tablecli/tablecli/releases/download/v0.3.1/tablecli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3c0c24346bc2127cd0c0c30eecc2fadd55b25b0d825e7e5c1f0e84e89a8ec757"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tablecli/tablecli/releases/download/v0.3.1/tablecli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "cf758e65ef629fa8bd48fbe187d7e8f7e0c7ec4ac2063aec258f3adcc56d8cd5"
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
