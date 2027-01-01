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
      url "https://github.com/fulmenhq/goneat/releases/download/v0.6.13/goneat_v0.6.13_darwin_arm64.tar.gz"
      sha256 "dfb9dc7f31ef22074b53da97344a32edfd9059362c3e8ed0b32d9383a1c52022"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fulmenhq/goneat/releases/download/v0.6.13/goneat_v0.6.13_linux_amd64.tar.gz"
      sha256 "62e4c51cbae10010159a0918c7759840b2e97912703a3df79a153f4857cb8553"
    end

    on_arm do
      url "https://github.com/fulmenhq/goneat/releases/download/v0.6.13/goneat_v0.6.13_linux_arm64.tar.gz"
      sha256 "753a3632750085d6e70e0284cd2a45fb89a1e0828468a07b1c5334f1b896620e"
    end
  end

  def install
    bin.install "goneat"
  end

  test do
    system bin/"goneat", "--version"
  end
end
