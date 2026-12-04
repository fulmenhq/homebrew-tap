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
      url "https://github.com/fulmenhq/goneat/releases/download/v0.6.11/goneat_v0.6.11_darwin_arm64.tar.gz"
      sha256 "c2de2ad352df3101229af4213a661c389e4bc4b97d113aa8b20864ace6a972d7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fulmenhq/goneat/releases/download/v0.6.11/goneat_v0.6.11_linux_amd64.tar.gz"
      sha256 "779d48f08719dd9fed56591e641f324f269c75ce789ef0646d233e35a2668b94"
    end

    on_arm do
      url "https://github.com/fulmenhq/goneat/releases/download/v0.6.11/goneat_v0.6.11_linux_arm64.tar.gz"
      sha256 "4da3d3120b68d1586aa5061ec633570e2410d3062491a5484568819af4fd14c8"
    end
  end

  def install
    bin.install "goneat"
  end

  test do
    system bin/"goneat", "--version"
  end
end
