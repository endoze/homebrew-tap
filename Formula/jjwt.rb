class Jjwt < Formula
  desc "jujutsu-backed worktrunk-compatible workspace manager"
  homepage "https://github.com/endoze/jjwt"
  version "0.2.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/endoze/jjwt/releases/download/v0.2.3/jjwt-aarch64-apple-darwin.tar.xz"
      sha256 "6250cd9739af846059895d14dbcdb35ce466f429366a614ffea1e7c0531e3b27"
    end
    if Hardware::CPU.intel?
      url "https://github.com/endoze/jjwt/releases/download/v0.2.3/jjwt-x86_64-apple-darwin.tar.xz"
      sha256 "119341cdc53a5c46d724bb484a098bc394c55d76cba27d62811e531e1fa66ccd"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/endoze/jjwt/releases/download/v0.2.3/jjwt-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "95e686d7f77523bb590ca6e1c8b997023928df211f48bff54bd3bc8e66b066d8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/endoze/jjwt/releases/download/v0.2.3/jjwt-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f15cc30abd714d83e4280a718cb76c869c1c62577e681c9b4e4058c7ea012dad"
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
