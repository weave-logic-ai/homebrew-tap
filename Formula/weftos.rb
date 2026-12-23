class Weftos < Formula
  desc "WeftOS: A portable AI kernel with process management, mesh networking, and cognitive substrate"
  homepage "https://github.com/WeftOS/weftos"
  version "0.8.6"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/WeftOS/weftos/releases/download/v0.8.6/weftos-aarch64-apple-darwin.tar.gz"
      sha256 "c0622171c23b8d787997bd8d01e782ddda30ce3a5edbc63b6947de2f46fca384"
    end
    if Hardware::CPU.intel?
      url "https://github.com/WeftOS/weftos/releases/download/v0.8.6/weftos-x86_64-apple-darwin.tar.gz"
      sha256 "2bd379ed2dd0c5612dfe4a7bf3e80a046ff6f7649a376e7475ccae2e5a7f9ef8"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/WeftOS/weftos/releases/download/v0.8.6/weftos-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4909da56f40d91f7ddf906b1157800480f9d3c1bfbcc7e797ef899f46998771c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/WeftOS/weftos/releases/download/v0.8.6/weftos-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6cbf2c95607c9459f46dff9d608afec24a12b87684b4253d2ba0e9e34480af73"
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
      bin.install "weftos"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "weftos"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "weftos"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "weftos"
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
