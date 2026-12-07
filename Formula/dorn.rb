class Dorn < Formula
  desc "Deterministic, source- and target-aware package manager for C and C++"
  homepage "https://github.com/dorn-project/dorn"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/dorn-project/dorn/releases/download/v0.1.0/dorn-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "36197a50f6cffce4dee824913653d163e6ce758d2b4e9acea8402b240843b91e"
    end
    on_intel do
      url "https://github.com/dorn-project/dorn/releases/download/v0.1.0/dorn-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "deaaa0ba9d8fb4157c4cf895347691c45e05c585b28ac2caa294e4253e838925"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dorn-project/dorn/releases/download/v0.1.0/dorn-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3222bf79df47622d39eb553a4cecee99297dcec4da0269cdfef22a19fd7927d3"
    end
    on_intel do
      url "https://github.com/dorn-project/dorn/releases/download/v0.1.0/dorn-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bcb39f6f608a784d6c43ac2960890485a1898f70ced4cac91bfb32a967027fbb"
    end
  end

  def install
    bin.install "dorn"
    bash_completion.install "completions/dorn.bash" => "dorn" if File.exist?("completions/dorn.bash")
    zsh_completion.install "completions/dorn.zsh" => "_dorn" if File.exist?("completions/dorn.zsh")
    fish_completion.install "completions/dorn.fish" if File.exist?("completions/dorn.fish")
  end

  test do
    assert_match "dorn #{version}", shell_output("#{bin}/dorn --version")
  end
end
