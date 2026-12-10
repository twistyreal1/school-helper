import 'dart:js_interop';

@JS('window')
external WindowExtension get _window;

extension type WindowExtension(JSObject _) implements JSObject {
  external MatchMediaExtension? matchMedia(String query);
  external NavigatorExtension? get navigator;
}

extension type MatchMediaExtension(JSObject _) implements JSObject {
  external bool get matches;
}

extension type NavigatorExtension(JSObject _) implements JSObject {
  external bool? get standalone;
}

bool isWebPwaInstalled() {
  try {
    final win = _window;

    final nav = win.navigator;
    if (nav?.standalone == true) {
      return true;
    }

    final mStandalone = win.matchMedia('(display-mode: standalone)');
    if (mStandalone?.matches == true) {
      return true;
    }

    final mFullscreen = win.matchMedia('(display-mode: fullscreen)');
    if (mFullscreen?.matches == true) {
      return true;
    }

    final mMinimal = win.matchMedia('(display-mode: minimal-ui)');
    if (mMinimal?.matches == true) {
      return true;
    }
  } catch (_) {

  }
  return false;
}

