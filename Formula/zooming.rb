# typed: false
# frozen_string_literal: true

class Zooming < Formula
  desc "Continuous verification CLI for humans and coding agents"
  homepage "https://zooming.computer"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/zoomingcomputer/zooming/releases/download/v0.1.0/zooming-darwin-arm64.tar.gz"
      sha256 "a945ff9d9b20f3639da632514a0b5a21a992e483a9836f71e84e5212b7672d43"
    end

    on_intel do
      url "https://github.com/zoomingcomputer/zooming/releases/download/v0.1.0/zooming-darwin-x64.tar.gz"
      sha256 "8f997eb2e0297f232dcf5f6816c8cf725f85fc0cccee484e7eb7b325928ad85f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zoomingcomputer/zooming/releases/download/v0.1.0/zooming-linux-arm64.tar.gz"
      sha256 "ee9ab9a80c64e18751e71e0a181af600e1c2c6957e7366f9279f734e2f11d588"
    end

    on_intel do
      url "https://github.com/zoomingcomputer/zooming/releases/download/v0.1.0/zooming-linux-x64.tar.gz"
      sha256 "7f64d0a5be9f43d4b265a2ad5e305b783267353c5b1aa4b3fc7c8a2be220a2d5"
    end
  end

  def install
    bin.install "zooming"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zooming --version")
  end
end
