class GitSpellcheck < Formula
  desc "Interactive spell-check for git commit messages"
  homepage "https://github.com/bdoney20/git-spellcheck"
  url "https://github.com/bdoney20/git-spellcheck/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "REPLACE_WITH_RELEASE_TARBALL_SHA256"
  license "MIT"
  version "0.1.0"

  depends_on "aspell"

  def install
    bin.install "bin/git-spellcheck"
  end

  def caveats
    <<~EOS
      Enable spell-check for repos you create from now on:
        git spellcheck install

      Enable for an existing repo:
        cd <repo> && git spellcheck install --here

      Add jargon to your personal dictionary:
        git spellcheck add EasyPost

      Bypass for a single commit:
        git commit --no-verify -m "..."
    EOS
  end

  test do
    assert_match "git-spellcheck #{version}", shell_output("#{bin}/git-spellcheck --version")
  end
end
