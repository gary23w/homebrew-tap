class FuckDataBrokers < Formula
  include Language::Python::Shebang

  desc "Make data brokers delete you: deletion letters, reply reading and chasing"
  homepage "https://github.com/gary23w/f-ck_data_brokers"
  url "https://files.pythonhosted.org/packages/30/6d/0edde50559187391579ed19ccb10ba5b74f04e04bc6411c2753e03e89ea0/fuck_data_brokers-1.0.0.post202612111726.tar.gz"
  sha256 "9778574d38fb1f0b0b2e73fbc5a1e6c238c5135ccaaa8eadf059c04bf25c4ce9"
  license "MIT"

  depends_on "python@3.14"

  # Standard library only: nothing to build. The launcher runs the package in src/, and the lists sit inside it.
  def install
    libexec.install "fuck_data_brokers.py", "src"
    chmod 0755, libexec/"fuck_data_brokers.py"
    rewrite_shebang detected_python_shebang, libexec/"fuck_data_brokers.py"
    bin.install_symlink libexec/"fuck_data_brokers.py" => "fuck-data-brokers"
  end

  test do
    ENV["FDB_HOME"] = testpath/"fdb"
    assert_match "Make data brokers delete you", shell_output("#{bin}/fuck-data-brokers --help")
    assert_match "brokers_known", shell_output("#{bin}/fuck-data-brokers status")
    # Started through the bin symlink above, the launcher found the package; its lists must be installed with it.
    lists = "import sys; sys.path.insert(0, '#{libexec}/src'); from fuck_data_brokers import registry; " \
            "assert all(p.exists() for p in (registry.BUNDLED_LIST, registry.MORE_LIST, registry.APPS_LIST)), " \
            "'lists missing'"
    system formula_opt_bin("python@3.14")/"python3.14", "-I", "-c", lists
  end
end
