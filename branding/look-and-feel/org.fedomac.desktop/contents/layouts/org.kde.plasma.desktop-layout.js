// Fedomac Plasma layout: slim system bar above a centered app dock.
// This follows the public Plasma scripting API and requires stock KDE widgets.

var oldPanels = panels();
for (var i = oldPanels.length - 1; i >= 0; --i) {
    oldPanels[i].remove();
}

var top = new Panel;
top.location = "top";
top.height = 34;
top.lengthMode = "fill";
top.addWidget("org.kde.plasma.kickoff");
top.addWidget("org.kde.plasma.panelspacer");
top.addWidget("org.kde.plasma.systemtray");
top.addWidget("org.kde.plasma.digitalclock");

var dock = new Panel;
dock.location = "bottom";
dock.height = 68;
dock.lengthMode = "fit";
dock.alignment = "center";
dock.hiding = "dodgewindows";
dock.addWidget("org.kde.plasma.icontasks");

var dockWidgets = dock.widgets("org.kde.plasma.icontasks");
if (dockWidgets.length > 0) {
    dockWidgets[0].currentConfigGroup = ["General"];
    dockWidgets[0].writeConfig("launchers", [
        "applications:org.kde.dolphin.desktop",
        "applications:firefox.desktop",
        "applications:org.kde.konsole.desktop",
        "applications:org.fedomac.utanium.desktop"
    ]);
}

var allDesktops = desktops();
for (var j = 0; j < allDesktops.length; ++j) {
    var desktop = allDesktops[j];
    desktop.wallpaperPlugin = "org.kde.image";
    desktop.currentConfigGroup = ["Wallpaper", "org.kde.image", "General"];
    desktop.writeConfig("Image", "file:///usr/share/wallpapers/Fedomac/contents/images/fedomac.svg");
}
