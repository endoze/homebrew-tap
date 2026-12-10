class Jjwt < Formula
  desc "jujutsu-backed worktrunk-compatible workspace manager"
  homepage "https://github.com/endoze/jjwt"
  version "0.2.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/endoze/jjwt/releases/download/v0.2.4/jjwt-aarch64-apple-darwin.tar.xz"
      sha256 "ac267efb7f4b468dbbe7e80627b3c9f143b6b999b92a8101f49a76da3906e288"
    end
    if Hardware::CPU.intel?
      url "https://github.com/endoze/jjwt/releases/download/v0.2.4/jjwt-x86_64-apple-darwin.tar.xz"
      sha256 "7bc868118c07f423547ca139f3e74237a2b2d100c6c54889dd24fbb96b643c05"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/endoze/jjwt/releases/download/v0.2.4/jjwt-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d7e66f6548ca423edf20d09bb037abb5132cde91d8dfa972fcf9595ea6ad8255"
    end
    if Hardware::CPU.intel?
      url "https://github.com/endoze/jjwt/releases/download/v0.2.4/jjwt-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f10d0bd1231c16c0a0f6cf789ac5334ee49d03de4d6d50631ff81400bf3ab428"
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
