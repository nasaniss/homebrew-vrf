cask "vrf-impact" do
  version "0.2.0"
  sha256 "077f3ed4a0485fafae3892f3956bafafb532a9e596eeb47d237485e676109f83"

  url "https://github.com/nasaniss/vrf-impact-vote/releases/download/v#{version}/VRF-Impact_#{version}_universal.zip"
  name "VRF Impact"
  desc "Host app for team voting on idea impact (reach and strength)"
  homepage "https://github.com/nasaniss/vrf-impact-vote"

  app "VRF Impact.app"

  # Приложение не подписано сертификатом Apple — снимаем карантин, чтобы оно открывалось
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/VRF Impact.app"]
  end

  zap trash: "~/Library/WebKit/ru.vrf.impactvote"
end
