class FuckDataBrokers < Formula
  include Language::Python::Shebang

  desc "Make data brokers delete you: deletion letters, reply reading and chasing"
  homepage "https://github.com/gary23w/f-ck_data_brokers"
  url "https://files.pythonhosted.org/packages/84/13/b2eb698faf203bc2088f2e504bab107e7c6097f268c752032ae8dc350adc/fuck_data_brokers-1.0.0.post202612021111.tar.gz"
  sha256 "0ee10c66432a315fe6f86fd75ea1386ced84f7bb26fef46f6772086945d9fd91"
  license "MIT"

  depends_on "python@3.14"

  # One file and its lists, standard library only: nothing to build. The lists sit next to the script, where it looks.
  def install
    libexec.install "fuck_data_brokers.py", "brokers.json", "more_brokers.json", "platforms.json", "learned.json"
    chmod 0755, libexec/"fuck_data_brokers.py"
    rewrite_shebang detected_python_shebang, libexec/"fuck_data_brokers.py"
    bin.install_symlink libexec/"fuck_data_brokers.py" => "fuck-data-brokers"
  end

  test do
    ENV["FDB_HOME"] = testpath/"fdb"
    assert_match "Make data brokers delete you", shell_output("#{bin}/fuck-data-brokers --help")
    assert_match "brokers_known", shell_output("#{bin}/fuck-data-brokers status")
    # Loaded through the bin symlink, the script must still find its lists in libexec.
    lists = "import runpy; g = runpy.run_path('#{bin}/fuck-data-brokers'); " \
            "assert all(g[n].exists() for n in ('BUNDLED_LIST', 'MORE_LIST', 'APPS_LIST')), 'lists missing'"
    system formula_opt_bin("python@3.14")/"python3.14", "-c", lists
  end
end
