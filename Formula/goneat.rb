class Goneat < Formula
  desc "Go developer tool for neat code and smooth workflows"
  homepage "https://github.com/fulmenhq/goneat"
  license "MIT"

  # No darwin-amd64 archive. The head spec gives unsupported platforms a
  # buildable fallback and keeps `brew readall --os=all --arch=all` valid.
  head "https://github.com/fulmenhq/goneat.git", branch: "main"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/fulmenhq/goneat/releases/download/v0.6.12/goneat_v0.6.12_darwin_arm64.tar.gz"
      sha256 "215b9d7c443804ec05b3c106adf708f0da56b9f83dc7f7a6745a3d10a43055e7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fulmenhq/goneat/releases/download/v0.6.12/goneat_v0.6.12_linux_amd64.tar.gz"
      sha256 "3012d1e568bfca2d515e7cb93b9d90699d582fe9f933c5bc43a0af184f64e8a5"
    end

    on_arm do
      url "https://github.com/fulmenhq/goneat/releases/download/v0.6.12/goneat_v0.6.12_linux_arm64.tar.gz"
      sha256 "6eb03c0d3cd5987dcf5a9413142af14aadce36db10eb4a896cec02f3487f8f18"
    end
  end

  def install
    bin.install "goneat"
  end

  test do
    system bin/"goneat", "--version"
  end
end
