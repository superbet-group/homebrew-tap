# typed: false
# frozen_string_literal: true

require_relative "custom_download_strategy"
class Gamcli < Formula
  desc "Bootstrap data (JWTs, login cookies) for local gaming development"
  homepage "https://github.com/superbet-group/gaming.common.cli"
  version "1.5.2"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/superbet-group/gaming.common.cli/releases/download/v1.5.2/gamcli_macos_x86_64", using: GitHubPrivateRepositoryReleaseDownloadStrategy
      sha256 "32adf3fe9aafba887d38943bcf63ae47bb842416b597c63250aab02d7c247783"

      def install
        # The private-release download strategy stages the asset under a hashed name, unexecutable.
        binary = buildpath.children.find(&:file?)
        binary.chmod 0755
        bin.install binary => "gamcli"
        generate_completions_from_executable(bin/"gamcli", "completion")
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/superbet-group/gaming.common.cli/releases/download/v1.5.2/gamcli_macos_aarch64", using: GitHubPrivateRepositoryReleaseDownloadStrategy
      sha256 "8b3a0d7112d676a06ea00ef33739661d9b1e9e14b0036ebb8db0b22b248d879e"

      def install
        # The private-release download strategy stages the asset under a hashed name, unexecutable.
        binary = buildpath.children.find(&:file?)
        binary.chmod 0755
        bin.install binary => "gamcli"
        generate_completions_from_executable(bin/"gamcli", "completion")
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/superbet-group/gaming.common.cli/releases/download/v1.5.2/gamcli_alpine_x86_64", using: GitHubPrivateRepositoryReleaseDownloadStrategy
      sha256 "790eccafa3c474b0513fc0ccba57fa0dcdcda30c3dff79db49a8e8fdf76581c0"

      def install
        # The private-release download strategy stages the asset under a hashed name, unexecutable.
        binary = buildpath.children.find(&:file?)
        binary.chmod 0755
        bin.install binary => "gamcli"
        generate_completions_from_executable(bin/"gamcli", "completion")
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/superbet-group/gaming.common.cli/releases/download/v1.5.2/gamcli_alpine_aarch64", using: GitHubPrivateRepositoryReleaseDownloadStrategy
      sha256 "c80581a7d3ba5a50782df0f89a2e2b733656b40c2a4b217565ac73008397103b"

      def install
        # The private-release download strategy stages the asset under a hashed name, unexecutable.
        binary = buildpath.children.find(&:file?)
        binary.chmod 0755
        bin.install binary => "gamcli"
        generate_completions_from_executable(bin/"gamcli", "completion")
      end
    end
  end

  test do
    assert_match "gamcli #{version}", shell_output("#{bin}/gamcli --version")
  end
end
