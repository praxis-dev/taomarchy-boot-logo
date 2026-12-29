import QtQuick

// The logo of Omarchy's boot screens, in place of the wordmark (Logo.qml of
// /usr/share/omarchy/default/splash/ui): nothing. The screens show only the
// unlock field and then the progress bar.
//
// Omarchy stands the field and the bar under the logo, and the logo in the
// middle of the screen. This empty one moves itself up by so much that the
// field and the bar come to the middle instead: half its own height, the 40
// below it and half the field's 48.
// The boot splash and the login screen place the logo itself (Splash.qml);
// the cover of the starting desktop places a Loader around it
// (startup-cover.qml), in pixels of the boot splash, which are the Loader's
// height over 190 (but on a screen narrower than the logo, where the bar
// stands a little off the middle).
Item {
  id: logo

  property color color

  width: 810
  height: 190

  readonly property Item placed: parent instanceof Loader ? parent : logo
  readonly property real unit: placed === logo ? 1 : placed.height / 190

  Binding {
    target: logo.placed.anchors
    property: "verticalCenterOffset"
    value: -(logo.placed.height / 2 + 64 * logo.unit)
  }
}
