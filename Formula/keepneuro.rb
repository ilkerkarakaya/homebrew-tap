class Keepneuro < Formula
  desc "Local, SHA-256-verified project memory and consistency checker for AI coding agents"
  homepage "https://github.com/ilkerkarakaya/keepneuro"
  version "2.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ilkerkarakaya/keepneuro/releases/download/v2.6.0/kn_2.6.0_darwin_arm64.tar.gz"
      sha256 "d6a903f1c284c5689a85f8a0057919f453d59562fba8d6422aa74ec086f3f14f"
    end

    on_intel do
      url "https://github.com/ilkerkarakaya/keepneuro/releases/download/v2.6.0/kn_2.6.0_darwin_amd64.tar.gz"
      sha256 "d11eadfdfdee0e73636757c5bf1a3171cc0bbb2449d99375032efdd07879f8c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ilkerkarakaya/keepneuro/releases/download/v2.6.0/kn_2.6.0_linux_arm64.tar.gz"
      sha256 "f2c955543dba26edf41af95e3b2768ff195f8f9adcb22c6b51460a9fe253293a"
    end

    on_intel do
      url "https://github.com/ilkerkarakaya/keepneuro/releases/download/v2.6.0/kn_2.6.0_linux_amd64.tar.gz"
      sha256 "632d9bc892e07193b303c1a815acf2ba9fbbc6bbaefcf3ab494c1d2b8e92a493"
    end
  end

  def install
    bin.install "kn"
    pkgshare.install "LICENSE", "THIRD_PARTY_NOTICES.txt", "licenses"
  end

  test do
    assert_match "kn #{version}", shell_output("#{bin}/kn version")
  end
end
