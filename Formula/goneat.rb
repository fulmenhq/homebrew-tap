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
      url "https://github.com/fulmenhq/goneat/releases/download/v0.6.10/goneat_v0.6.10_darwin_arm64.tar.gz"
      sha256 "23e9f80660653ea90bee088b21e5e57821c01cfdcb9ddc77d2e1692e26742677"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fulmenhq/goneat/releases/download/v0.6.10/goneat_v0.6.10_linux_amd64.tar.gz"
      sha256 "3b1d73ba43f40469ffd75cc12bcc4e9105f8dfa0059c13c31ca7d9ea73240042"
    end

    on_arm do
      url "https://github.com/fulmenhq/goneat/releases/download/v0.6.10/goneat_v0.6.10_linux_arm64.tar.gz"
      sha256 "c071dc86f14b81b2987b7e22b1df2582095aa11d02de8d9cb540ae31a06a86c5"
    end
  end

  def install
    bin.install "goneat"
  end

  test do
    system bin/"goneat", "--version"
  end
end
