class Jjwt < Formula
  desc "jujutsu-backed worktrunk-compatible workspace manager"
  homepage "https://github.com/endoze/jjwt"
  version "0.2.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/endoze/jjwt/releases/download/v0.2.1/jjwt-aarch64-apple-darwin.tar.xz"
      sha256 "319a37a2f02df1fe6c01a8614f0284f62927a263f5b516f9f903281e1696274a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/endoze/jjwt/releases/download/v0.2.1/jjwt-x86_64-apple-darwin.tar.xz"
      sha256 "8916d3ec6734a10dc8198ea1961e8c37c67976bd88b507f38765bd0a82a65d03"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/endoze/jjwt/releases/download/v0.2.1/jjwt-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ab5a880c335550911445e2043de21ca74210f7833263d25c1b3ac555df753343"
    end
    if Hardware::CPU.intel?
      url "https://github.com/endoze/jjwt/releases/download/v0.2.1/jjwt-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "58e46e9114a9b80e2a3c4176e9e19d48145c86d274ca845219cb967bd24e6712"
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
