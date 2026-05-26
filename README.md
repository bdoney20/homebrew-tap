# bdoney20/homebrew-tap

Personal Homebrew tap.

## Usage

```sh
brew tap bdoney20/tap
brew install <formula>
```

## Formulas

| Formula | Description |
|---|---|
| [git-spellcheck](https://github.com/bdoney20/git-spellcheck) | Interactive spell-check for git commit messages. |

## Releasing a new formula version

1. Tag a release in the upstream repo and push the tag.
2. Get the tarball SHA:

   ```sh
   curl -sL https://github.com/bdoney20/<repo>/archive/refs/tags/v<version>.tar.gz | shasum -a 256
   ```

3. Update `version`, `url`, and `sha256` in the corresponding `Formula/*.rb`.
4. Commit + push.
