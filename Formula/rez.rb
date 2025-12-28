class Rez < Formula
    desc "AI-powered resume editor CLI"
    homepage "https://github.com/hegade/rez-releases"
    version "1.0.0"
    license "MIT"
  
    depends_on arch: :arm64
    depends_on "typst"
    depends_on "poppler"
  
    url "https://github.com/hegade/rez-releases/releases/download/v1.0.0/rez"
    sha256 "8ce3348330d1ea4ef370cb088fea90ba7180bdd037d5af78ab0a4d4c8deb55dc"
  
    def install
      bin.install "rez"
    end
  
    def caveats
      <<~EOS
        Set your OpenRouter API key:
          export OPENROUTER_API_KEY=your_key
  
        Add to ~/.zshrc to persist.
  
        Usage:
          rez ./resume-folder
      EOS
    end
  
    test do
      system "#{bin}/rez", "--help"
    end
  end