# typed: false
# frozen_string_literal: true

# ZeaShell - DataFrame Shell for modern file formats
class Zeashell < Formula
  desc "DataFrame shell for CSV, JSON, XML, Parquet with Unix pipe semantics"
  homepage "https://github.com/open-tempest-labs/zeashell"
  url "https://github.com/open-tempest-labs/zeashell/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "2ee98afc8b055e1a9fa7d04b3d9c3944b06930b32891408af0405db9f1ca9d8c"
  license "Apache-2.0"
  head "https://github.com/open-tempest-labs/zeashell.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/zea"
  end

  test do
    # Test version command
    assert_match "0.1.0", shell_output("#{bin}/zea --version")

    # Test basic CSV loading and filtering
    (testpath/"test.csv").write <<~EOS
      name,age,city
      Alice,30,SF
      Bob,25,LA
      Charlie,35,SF
    EOS

    output = shell_output("#{bin}/zea load test.csv | #{bin}/zea filter \"city = 'SF'\"")
    assert_match "Alice", output
    assert_match "Charlie", output
    refute_match "Bob", output

    # Test group by
    output = shell_output("#{bin}/zea load test.csv | #{bin}/zea group city --count=1")
    assert_match "SF", output
    assert_match "LA", output
  end
end
