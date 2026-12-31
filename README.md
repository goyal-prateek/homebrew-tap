# Homebrew Tap

## Debrix Dictate

Install [Debrix Dictate](https://github.com/goyal-prateek/debrix-dictate) on an Apple silicon Mac with Xcode 27 or later. If standalone Command Line Tools are installed, Homebrew requires them to support your macOS version.

```sh
brew tap goyal-prateek/tap
brew trust --formula goyal-prateek/tap/debrix-dictate
brew install goyal-prateek/tap/debrix-dictate
debrix-dictate
```

Homebrew builds the app locally. Run `debrix-dictate` to open it from Applications. Use **Settings → General** in the app to turn on **Open at Login** or install updates.

## Burrow

Install the [Burrow terminal dashboard](https://github.com/goyal-prateek/burrow) on macOS.

```sh
brew install goyal-prateek/tap/burrow-cli
burrow
```

Run `burrow help` to see all commands and flags. Use `burrow help publish` for port and hostname examples.

Press Enter for the offline demo. To make a local HTTP app public, connect a domain managed by Cloudflare DNS and publish its port:

```sh
burrow setup
burrow publish 3000
```

Use `burrow publish blog 3000` to choose a subdomain. See the [publishing guide](https://github.com/goyal-prateek/burrow#publish-an-app) for details.

Upgrade with `brew update` followed by `brew upgrade goyal-prateek/tap/burrow-cli`.
