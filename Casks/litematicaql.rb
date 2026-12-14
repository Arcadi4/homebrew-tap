cask "litematicaql" do
  arch arm: "arm64", intel: "x86_64"

  version "1.5.7"
  sha256 arm:   "a1d36c8dbc3bb44f8e5acf5b1b7d47a90e2e37a62cf13cb016f36d7a191a4695",
         intel: "09054a963a8490ffd62d276b6c8bbf4f6409ef245221d93deb198468c78acb7f"

  # Packages are built by `just release`, which names the archives with the bare
  # version even though the tag keeps its leading v. The Cloudflare mirror serves
  # those release archives unchanged, so the checksums above match both hosts.
  url "https://download.arcadia.moe/litematicaql/LitematicaQL-#{version}-#{arch}.zip"
  name "LitematicaQL"
  desc "Quick Look preview extension for Litematica schematics"
  homepage "https://github.com/Arcadi4/LitematicaQL"

  # The mirror has no version index, so new releases are still discovered from
  # the GitHub release tags; only the download URL points at the mirror.
  livecheck do
    url "https://github.com/Arcadi4/LitematicaQL"
    strategy :github_releases
  end

  depends_on macos: :ventura

  app "LitematicaQL.app"
end
