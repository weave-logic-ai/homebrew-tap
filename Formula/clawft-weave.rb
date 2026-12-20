class ClawftWeave < Formula
  desc "WeftOS operator CLI (weaver) — kernel management, services, and agent orchestration"
  homepage "https://github.com/WeftOS/weftos"
  version "0.8.5"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/WeftOS/weftos/releases/download/v0.8.5/clawft-weave-aarch64-apple-darwin.tar.gz"
      sha256 "04626b2e8dc63f0b271bd3dad5371040ff8e28a279fb188a9ba01c87b15bba39"
    end
    if Hardware::CPU.intel?
      url "https://github.com/WeftOS/weftos/releases/download/v0.8.5/clawft-weave-x86_64-apple-darwin.tar.gz"
      sha256 "448e9dc1091cb89dbc1b29f05963bfdfedc3ec938717f2b2c48cbd1c1056566b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/WeftOS/weftos/releases/download/v0.8.5/clawft-weave-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8f3e7cec4dc9acd70edb3fc4a3d6d3b174c5bc6257740c91cde823e609da16e4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/WeftOS/weftos/releases/download/v0.8.5/clawft-weave-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9528432460a57ff9feb68412a4d9403a557cc5db87ba6307ed70a1755c3558f4"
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
