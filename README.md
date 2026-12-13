# Cotorra for Homebrew

[Cotorra](https://cotorra-mac.vercel.app/) is free, open-source voice
dictation for Mac that works offline. Hold a key and speak in the app you are
using, and Cotorra writes what you said.

## Install

For Apple Silicon Macs (M1 or later) running macOS 14 or newer. With
[Homebrew](https://brew.sh/), paste this line in Terminal:

```sh
brew install --cask realed11/cotorra/cotorra
```

On first launch Cotorra asks for Microphone and Accessibility access and
downloads its models, about 1.4 GB. Afterwards it checks for new versions
itself.

## Remove

```sh
brew uninstall --cask cotorra
```

Add `--zap` to delete its data too: your dictations, vocabulary and models.

The app's code is at [realed11/cotorra](https://github.com/realed11/cotorra).
