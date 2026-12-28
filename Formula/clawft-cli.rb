class ClawftCli < Formula
  desc "CLI binary (weft) for clawft"
  homepage "https://github.com/WeftOS/weftos"
  version "0.8.7"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/WeftOS/weftos/releases/download/v0.8.7/clawft-cli-aarch64-apple-darwin.tar.gz"
      sha256 "92e93aaf66c89f6e211c6d69e83a0443f025f9377a8e769c24ff42821810bfdc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/WeftOS/weftos/releases/download/v0.8.7/clawft-cli-x86_64-apple-darwin.tar.gz"
      sha256 "6683dbf0b7cee899596dc58b52473778f437d07993ba9e27db84178ed7da6e46"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/WeftOS/weftos/releases/download/v0.8.7/clawft-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3460067c3fe9b97951648bdcf8862ff0c963cdba09b4c5a8b623997871135365"
    end
    if Hardware::CPU.intel?
      url "https://github.com/WeftOS/weftos/releases/download/v0.8.7/clawft-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "57737e6e01c9ba76585fe97f03a6f9870df05b5ce56a6392fbd2968be98c5ae1"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "weft"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "weft"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "weft"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "weft"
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
