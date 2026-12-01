# typed: false
# frozen_string_literal: true

require_relative "custom_download_strategy"
class Gamcli < Formula
  desc "Bootstrap data (JWTs, login cookies) for local gaming development"
  homepage "https://github.com/superbet-group/gaming.common.cli"
  version "1.5.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/superbet-group/gaming.common.cli/releases/download/v1.5.0/gamcli_macos_x86_64", using: GitHubPrivateRepositoryReleaseDownloadStrategy
      sha256 "24c18ba3937ef5d351b67d50df033e80c0c38a9fde6357cd793a17ccf789bf72"

      def install
        # The private-release download strategy stages the asset under a hashed name, unexecutable.
        binary = buildpath.children.find(&:file?)
        binary.chmod 0755
        bin.install binary => "gamcli"
        generate_completions_from_executable(bin/"gamcli", "completion")
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/superbet-group/gaming.common.cli/releases/download/v1.5.0/gamcli_macos_aarch64", using: GitHubPrivateRepositoryReleaseDownloadStrategy
      sha256 "fe8377b7941dcda4fe6252e2ee47bbeb4a41c9cca6119c5059929d40cb62ddfb"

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
      url "https://github.com/superbet-group/gaming.common.cli/releases/download/v1.5.0/gamcli_alpine_x86_64", using: GitHubPrivateRepositoryReleaseDownloadStrategy
      sha256 "ea677eb817517f271d746ce63761a520a37041f380a6de6f586a9a80a4498fdd"

      def install
        # The private-release download strategy stages the asset under a hashed name, unexecutable.
        binary = buildpath.children.find(&:file?)
        binary.chmod 0755
        bin.install binary => "gamcli"
        generate_completions_from_executable(bin/"gamcli", "completion")
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/superbet-group/gaming.common.cli/releases/download/v1.5.0/gamcli_alpine_aarch64", using: GitHubPrivateRepositoryReleaseDownloadStrategy
      sha256 "e3b1fc13b9035d47eb6238ca74bf429fe9d774d312330daaf888043a2bb58899"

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
