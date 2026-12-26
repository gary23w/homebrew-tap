class FuckDataBrokers < Formula
  include Language::Python::Shebang

  desc "Make data brokers delete you: deletion letters, reply reading and chasing"
  homepage "https://github.com/gary23w/f-ck_data_brokers"
  url "https://files.pythonhosted.org/packages/85/a8/e49f4cee4ec376c17e28adbd8260af6fd87c3d2f4d41087d959eba13a03b/fuck_data_brokers-1.0.0.post202612260310.tar.gz"
  sha256 "e78bad31379f50a47eadf12fdd1265d14fc81a253c5b7bc23ebecd9153d973aa"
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
