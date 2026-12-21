{
  version = "0.1.27";
  srcHash = "sha256-Fmw8u25KkRBaBfHDe6O3ZXbTGQ8Gd+Y4aEz/0Z/xe9s=";
  npmDepsHash = "sha256-534jscCnU71BM4rsi2A2rfrL10HJPu8Chf6QjgxFjpU=";

  # Chromium revision + Chrome for Testing browserVersion shipped with this
  # playwright-cli release (read from playwright-core/browsers.json).
  chromiumRevision = "1259";
  chromiumBrowserVersion = "160.0.8195.19";

  # Per-platform sha256 of the chrome + chrome-headless-shell zips from
  # https://cdn.playwright.dev/builds/cft/<chromiumBrowserVersion>/<platform>/
  # linux-arm64 is not published by Chrome for Testing upstream.
  chromiumHashes = {
    x86_64-linux = {
      chromium = "sha256-uilZGTgv+WlZYHVO8DNAXxFDGDt+KAGur6czcYUOfog=";
      headless = "sha256-CAmSi32J//X7sPE1r9k7lQvo1CYGMe2oP5q3vaI+Xis=";
    };
    x86_64-darwin = {
      chromium = "sha256-/jSShcEmSAGcaYtO+yJByu4c8tSZdwTrFLvLa1aDYxA=";
      headless = "sha256-Yp8qYVEhi0CCYTSPGVwRPWBO9kg7jw1oe3Jcj5mLFPs=";
    };
    aarch64-darwin = {
      chromium = "sha256-N2kccR4O1FZWMAPAywc1CK2XhbX3mySFwKg8DfmOCgs=";
      headless = "sha256-s9P2eTBRZN4VFBrm1H7ndoSuryffGDheDlEWAeOMo9o=";
    };
  };

  # ffmpeg revision shipped with this playwright-cli release (read from
  # playwright-core/browsers.json). Playwright records video through this
  # binary at $PLAYWRIGHT_BROWSERS_PATH/ffmpeg-<revision>/ffmpeg-<platform>.
  ffmpegRevision = "1013";

  # Per-platform sha256 of the ffmpeg zips from
  # https://cdn.playwright.dev/builds/ffmpeg/<ffmpegRevision>/ffmpeg-<platform>.zip
  ffmpegHashes = {
    x86_64-linux = "sha256-7phkNNFY90+12cX/EJICbO7bY/Mk/pC1volGCSa3tnk=";
    x86_64-darwin = "sha256-/98IqxPe8rY+ge2XguOd68W9SYIg6OE0+aNumE222ds=";
    aarch64-darwin = "sha256-Y+SM6NSm2dSWOD5axVeyZGbnGfopEmu71fX3AWrJIpw=";
  };
}
