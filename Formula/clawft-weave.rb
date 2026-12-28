class ClawftWeave < Formula
  desc "WeftOS operator CLI (weaver) — kernel management, services, and agent orchestration"
  homepage "https://github.com/WeftOS/weftos"
  version "0.8.7"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/WeftOS/weftos/releases/download/v0.8.7/clawft-weave-aarch64-apple-darwin.tar.gz"
      sha256 "21e1fc467b9606ef2c19d4a2144634a779bc3a72e799c92aff8e6e4160b38571"
    end
    if Hardware::CPU.intel?
      url "https://github.com/WeftOS/weftos/releases/download/v0.8.7/clawft-weave-x86_64-apple-darwin.tar.gz"
      sha256 "5fefd0fda0e36d1bb310d3662f6f6d0b91fb16b4f315f8f23e06ca47a6abb693"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/WeftOS/weftos/releases/download/v0.8.7/clawft-weave-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2a404b91d965536de1d2af72cf13241b3506b96c8abcd9ac4a4de67df4996ea4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/WeftOS/weftos/releases/download/v0.8.7/clawft-weave-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "99fb7ee06241bdf69a992d7e3f7435ea2fe1a710ae8120e2cd62b6a406831f37"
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
      bin.install "git-remote-weftos", "weaver"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "git-remote-weftos", "weaver"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "git-remote-weftos", "weaver"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "git-remote-weftos", "weaver"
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
