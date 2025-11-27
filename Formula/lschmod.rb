class Lschmod < Formula
  desc        "Display files and directories in tree structure with numeric chmod permissions"
  homepage    "https://github.com/thaikolja/lschmod"
  url         "https://github.com/thaikolja/lschmod/releases/download/v1.0.0/lschmod-v1.0.0.tar.gz"
  sha256      "4a54c3029bcf2bd1b51cd991ef6802e70cd9f33229fb13c1aaac8e4d9c8e1bcf"
  license     "MIT"

  def install
    bin.install "lschmod"
  end

  test do
    # Test that the command runs and shows permissions
    output = shell_output("#{bin}/lschmod #{testpath}")
    assert_match "755", output
  end
end
