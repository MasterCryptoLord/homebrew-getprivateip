class Getprivateip < Formula
  desc "Use your GetPrivateIP dedicated IP from the terminal"
  homepage "https://getprivateip.com/"
  url "https://getprivateip.com/download/cli/1.0.0/getprivateip"
  sha256 "1ff689388eb8e0647972b1d1d56d18a6e264f244559e4384c46d80eb588990bb"
  license :cannot_represent

  def install
    bin.install "getprivateip"
  end

  def caveats
    <<~EOS
      Sign in with the API key from your dashboard (Settings > API key):
        getprivateip login

      On a Mac, install the GetPrivateIP app and connect once first: the
      command-line tool uses its security helper.
        brew install --cask mastercryptolord/getprivateip/getprivateip
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/getprivateip version")
  end
end
