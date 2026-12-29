class Tablecli < Formula
  desc "Fast, portable terminal UI for browsing databases"
  homepage "https://github.com/tablecli/tablecli"
  version "0.3.5"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/tablecli/tablecli/releases/download/v0.3.5/tablecli-aarch64-apple-darwin.tar.xz"
      sha256 "55a6fb0bc4948e0af112f647e1134440b6df7760ecd7cd4ca598f3e164b1a608"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tablecli/tablecli/releases/download/v0.3.5/tablecli-x86_64-apple-darwin.tar.xz"
      sha256 "c0548ef129c2215217991cf7ee6c1c022c7413548b56bc2b27dc4ec4458aa5e7"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/tablecli/tablecli/releases/download/v0.3.5/tablecli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c9dec86157a632f243dbac87a61da330396305013ab8064cefd05fb29d22f7e9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tablecli/tablecli/releases/download/v0.3.5/tablecli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "000424a657380cc9b6d4f4b3bb31c3a9fc504d7572dc6dfe9319e5335d46806b"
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
