class Tablecli < Formula
  desc "Fast, portable terminal UI for browsing databases"
  homepage "https://github.com/tablecli/tablecli"
  version "0.2.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/tablecli/tablecli/releases/download/v0.2.2/tablecli-aarch64-apple-darwin.tar.xz"
      sha256 "db2c8a4ec6419fda4dece376233eaa4fa6db599568a27d953fe2e54b2300c4a7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tablecli/tablecli/releases/download/v0.2.2/tablecli-x86_64-apple-darwin.tar.xz"
      sha256 "517f628ec666360d5b38fe66b8701ea52e8f382bd453cb5053b3f14670bdea3e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/tablecli/tablecli/releases/download/v0.2.2/tablecli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "57d3294baf255b5a66f6d7630e5718b57eeb36f9291851f79e2168892c19312d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tablecli/tablecli/releases/download/v0.2.2/tablecli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "dd80eb56bfeee8aa7290da861795b1722d800aea948479e34a16e4871f38b444"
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
