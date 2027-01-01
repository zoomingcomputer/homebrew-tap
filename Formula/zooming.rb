# typed: false
# frozen_string_literal: true

class Zooming < Formula
  desc "Continuous verification CLI for humans and coding agents"
  homepage "https://zooming.computer"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/zoomingcomputer/zooming/releases/download/v0.1.1/zooming-darwin-arm64.tar.gz"
      sha256 "d9647fea369d0cca2d17e793ffe901f59405346c28b2b6cfcf61b510bb6c2c9f"
    end

    on_intel do
      url "https://github.com/zoomingcomputer/zooming/releases/download/v0.1.1/zooming-darwin-x64.tar.gz"
      sha256 "b53a8b8938637baee3039b8ad5a1e01cb606b5413c43db373812ca91ee681492"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zoomingcomputer/zooming/releases/download/v0.1.1/zooming-linux-arm64.tar.gz"
      sha256 "3e99045f9bd52d4400731277b7c40e4930f36c1b20fc11ba01f42b5db5900dca"
    end

    on_intel do
      url "https://github.com/zoomingcomputer/zooming/releases/download/v0.1.1/zooming-linux-x64.tar.gz"
      sha256 "f46895c96df0cef0d1a9a7bc85f2f42add76066568efac4393a6ee67a88aee34"
    end
  end

  def install
    bin.install "zooming"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zooming --version")
  end
end
