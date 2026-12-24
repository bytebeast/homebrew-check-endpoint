class CheckEndpoint < Formula
  include Language::Python::Virtualenv

  desc "Live per-phase HTTP timing probe, curl-style"
  homepage "https://github.com/bytebeast/check-endpoint"
  url "https://github.com/bytebeast/check-endpoint/archive/refs/tags/v4.3.0.tar.gz"
  sha256 "bb745eb0f38dc702b297e8f7720fd78f37e30118f568b02492975a146d210587"
  license "MIT"

  depends_on "curl"
  # pycurl links libssl itself. Must be the same OpenSSL curl links, or the
  # process loads two of them. Check `brew deps curl` when curl moves.
  depends_on "openssl@4"
  depends_on "python@3.15"

  resource "pycurl" do
    url "https://files.pythonhosted.org/packages/53/41/6314ccca5560f04b928ef865014f54fd8fe57b14bf2cad94e368076e2754/pycurl-7.49.1.tar.gz"
    sha256 "585a18be40347ac9129efa41dec37e7250fb3f204d88be91cee77284e327a899"
  end

  def install
    # macOS ships its own curl-config, which would build pycurl against the
    # system libcurl (no HTTP/3). Point it at the brewed one on every platform.
    ENV["PYCURL_CURL_CONFIG"] = formula_opt_bin("curl")/"curl-config"
    venv = virtualenv_create(libexec, "python3.15")
    venv.pip_install resources

    inreplace "check-endpoint", %r{\A#!/usr/bin/env python3$}, "#!#{venv.root}/bin/python"
    libexec.install "check-endpoint"
    bin.install_symlink libexec/"check-endpoint"
    bash_completion.install "contrib/completions/check-endpoint.bash" => "check-endpoint"
    zsh_completion.install "contrib/completions/_check-endpoint"
  end

  test do
    assert_match "usage: check-endpoint", shell_output("#{bin}/check-endpoint --help")

    # Nothing listens on loopback port 1, so this needs no network but still
    # proves pycurl loaded and drove a real request. Exit 3 is "no HTTP response".
    assert_match "<CONN-FAIL>", shell_output("#{bin}/check-endpoint http://127.0.0.1:1", 3)
  end
end
