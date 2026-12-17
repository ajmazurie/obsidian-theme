
Prerequisite:
- **Sass** (https://sass-lang.com/install); `brew install sass/sass/sass`

Usage:
- `make build` compiles `src/obsidian.sass` into `target/obsidian.css`.
- `OBSIDIAN_VAULT="/path/to/vault" make install` copies `target/obsidian.css` into `.obsidian/snippets/` for each space-separated vault path in `OBSIDIAN_VAULT`.
- `make clean` removes `target/`.
