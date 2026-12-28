cask "rayfind" do
  version "0.1.1"
  sha256 "0252e738ee47dcbadb622f55582bf604e205a876b0e4be7a569a76d5d0f20482"

  url "https://github.com/daliaabbruciati/rayFind/releases/download/v#{version}/RayFind-#{version}-macOS-universal.zip",
      verified: "github.com/daliaabbruciati/rayFind/"
  name "RayFind"
  desc "Offline file launcher that indexes exFAT USB drives and SD cards"
  homepage "https://github.com/daliaabbruciati/rayFind"

  depends_on macos: ">= :sonoma"

  app "RayFind.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/RayFind.app"]
  end

  caveats <<~EOS
    RayFind is ad-hoc signed and not notarized by Apple.
    The installer removes the quarantine flag automatically; on first launch,
    grant Full Disk Access in System Settings > Privacy & Security.
  EOS
end
