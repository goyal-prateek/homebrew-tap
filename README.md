# Burrow for Homebrew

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
