class ClawftGuiEgui < Formula
  desc "egui/eframe native GUI spike for ClawFT — ports the 12 core UI blocks"
  homepage "https://github.com/WeftOS/weftos"
  version "0.8.5"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/WeftOS/weftos/releases/download/v0.8.5/clawft-gui-egui-aarch64-apple-darwin.tar.gz"
      sha256 "b1f78281cde3f72cc50722d1f3defddd14c2341fa66bb348c890d62b7a70fe2c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/WeftOS/weftos/releases/download/v0.8.5/clawft-gui-egui-x86_64-apple-darwin.tar.gz"
      sha256 "d0aaf58f56ba4dbdd58fb192b42f507e7f5e311f4c64f97bc16ca23c4d335e28"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/WeftOS/weftos/releases/download/v0.8.5/clawft-gui-egui-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "23512d127984544814cd281904cab4fb810b382b85b381b5110d9925ed149a68"
    end
    if Hardware::CPU.intel?
      url "https://github.com/WeftOS/weftos/releases/download/v0.8.5/clawft-gui-egui-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b37a1341d1008ae320d1e7bc329903cbe811991a653d35150e8f5124fab7792"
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
      bin.install "weft-gui-egui"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "weft-gui-egui"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "weft-gui-egui"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "weft-gui-egui"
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
