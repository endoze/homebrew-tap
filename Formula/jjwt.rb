class Jjwt < Formula
  desc "jujutsu-backed worktrunk-compatible workspace manager"
  homepage "https://github.com/endoze/jjwt"
  version "0.2.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/endoze/jjwt/releases/download/v0.2.2/jjwt-aarch64-apple-darwin.tar.xz"
      sha256 "236fd1275caa3141d991233029fb45219236d29db3ab1b0c3d9d3c9ab8e7faf5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/endoze/jjwt/releases/download/v0.2.2/jjwt-x86_64-apple-darwin.tar.xz"
      sha256 "0ea6002c79d047cb6442136509823b77956988b865ae19bf126d96e8925cc611"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/endoze/jjwt/releases/download/v0.2.2/jjwt-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "05fb642c04692a42324ce150e2c7b86fabeb2531dd75e9aac7b9651fcb4bff43"
    end
    if Hardware::CPU.intel?
      url "https://github.com/endoze/jjwt/releases/download/v0.2.2/jjwt-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d1a45800f6c299af5ef5f7566faf41a095e0743d1664ba6ee4180a38e3b51682"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "jjwt"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "jjwt"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "jjwt"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "jjwt"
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
