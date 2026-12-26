class Likec4Patched < Formula
  desc "Architecture modeling tool with live diagrams from code (patched)"
  homepage "https://likec4.dev"
  url "https://github.com/DenisMayorko/likec4/releases/download/v1.62.0-patched.1/likec4-1.62.0.tgz"
  sha256 "166e22143f1748379838b4e2e14c1c1a4d2a18df9636faeb387817a812b31f31"
  license "MIT"
  revision 1

  depends_on "graphviz"
  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")

    generate_completions_from_executable(bin/"likec4", "completion", shells: [:bash, :zsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/likec4 --version")

    (testpath/"test.c4").write <<~C4
      specification {
        element system
        element component
      }
      model {
        sys = system 'Test System' {
          api = component 'API'
          db = component 'Database'
        }
        api -> db 'queries'
      }
      views {
        view index {
          include *
        }
      }
    C4

    system bin/"likec4", "validate", testpath
    system bin/"likec4", "export", "json", "-o", testpath/"output.json", testpath
    json_output = JSON.parse((testpath/"output.json").read)
    assert json_output.key?("views"), "Expected JSON export to contain views"
    assert json_output.key?("elements"), "Expected JSON export to contain elements"
  end
end
