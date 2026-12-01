cask "vrf-impact" do
  version "0.1.1"
  sha256 "51a5aad5070b024bd8a8849c193221a03ee01b38749c0b83c6ae992bb54c89af"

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
