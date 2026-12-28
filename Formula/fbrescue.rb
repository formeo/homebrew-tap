class Fbrescue < Formula
  desc "Read-only recovery for damaged Firebird databases"
  homepage "https://github.com/formeo/fbrescue"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/formeo/fbrescue/releases/download/v1.0.0/fbrescue_v1.0.0_darwin_amd64.tar.gz"
      sha256 "f813a7a5a46977431218eadd9a9a3e6994f154b142860bdb0e8585c2e5e455b8"
    end
    on_arm do
      url "https://github.com/formeo/fbrescue/releases/download/v1.0.0/fbrescue_v1.0.0_darwin_arm64.tar.gz"
      sha256 "aae3215d4a6c73457c5fd799ea542ac3aea94cab9f4cc4d6891ba82aaeaabf13"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/formeo/fbrescue/releases/download/v1.0.0/fbrescue_v1.0.0_linux_amd64.tar.gz"
      sha256 "3dac3f5ecb3db0d84f47fcdc26dfbb676fa6d6be393ce56cac7cfb8ffa8e14ea"
    end
    on_arm do
      url "https://github.com/formeo/fbrescue/releases/download/v1.0.0/fbrescue_v1.0.0_linux_arm64.tar.gz"
      sha256 "c9cc8149a35725d82ae4ffe01c2d37327e59a591d7d7e6befdf9d9eab1331bfa"
    end
  end

  def install
    bin.install "fbrescue"
  end

  test do
    assert_equal "fbrescue v#{version}", shell_output("#{bin}/fbrescue version").strip
  end
end
