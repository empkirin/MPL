# Third-party notices

## UI Moments (motion components)

- Repository: https://github.com/guanmo-ai/ui-moments
- License: MIT
- License text: [ui-moments-LICENSE.txt](licenses/ui-moments-LICENSE.txt)

MPL Studio adapts the interaction patterns and CSS/JS behaviour of **Leaf Tabs**,
**Ink Switch**, **Download Ring**, **Copy Button**, **Hold to Confirm** and
**Code Shake** into React/CSS components. The visual language is restyled with
MPL Studio's own tokens. The originals are standalone HTML examples.

## @breezystack/lamejs (MP3 encoder)

- Version: 1.2.7
- License: LGPL-3.0
- Source: https://github.com/breezystack/lamejs
- Upstream LAME project: https://lame.sourceforge.io/
- License text: [lamejs-LICENSE.txt](licenses/lamejs-LICENSE.txt)

The MP3 export is performed in a Web Worker by this library. The library is
distributed unmodified as part of the MPL Studio web bundle. MPL Studio itself
is not a LAME derivative; the encoder is used as a separate module through its
public JavaScript API.

If you modify the encoder module, you must release those modifications under
the LGPL.
