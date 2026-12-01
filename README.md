# gh-repo-bootstrap

Scaffold a new public-ready GitHub repo folder in one command: README skeleton, MIT LICENSE, `.gitignore`, and `git init` on `main`.

## Usage

```bash
./bootstrap.sh my-tool "One-line description of my tool"
cd my-tool
# edit README.md, add code, then:
gh repo create my-tool --public --source . --push
```

Requires `git`. `gh` is only needed for the last step.

## Contributing

Issues and pull requests are welcome.

## License

MIT. See [LICENSE](LICENSE).
