// macOS-style top bar
var top = new Panel;
top.location = "top";
top.height = 30;
top.addWidget("org.kde.plasma.appmenu");
top.addWidget("org.kde.plasma.panelspacer");
top.addWidget("org.kde.plasma.systemtray");
top.addWidget("org.kde.plasma.digitalclock");

// Floating dock with a Windows-style start menu
var dock = new Panel;
dock.location = "bottom";
dock.height = 56;
dock.floating = true;
dock.alignment = "center";
dock.lengthMode = "fit";
dock.addWidget("org.kde.plasma.kickoff");
var tasks = dock.addWidget("org.kde.plasma.icontasks");
tasks.currentConfigGroup = ["General"];
tasks.writeConfig("launchers", [
  "applications:org.kde.dolphin.desktop",
  "applications:org.mozilla.firefox.desktop",
  "applications:org.kde.discover.desktop",
  "applications:nova-ai.desktop",
  "applications:nova-settings.desktop"
]);

desktops().forEach(function (d) {
  d.wallpaperPlugin = "org.kde.image";
  d.currentConfigGroup = ["Wallpaper", "org.kde.image", "General"];
  d.writeConfig("Image", "file:///usr/share/wallpapers/nova.svg");
  d.addWidget("org.kde.plasma.analogclock", 60, 80, 220, 220);
  d.addWidget("org.kde.plasma.systemmonitor.cpu", 60, 320, 220, 180);
});
