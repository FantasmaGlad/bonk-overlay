<p align="center">
  <img src="docs/icons/gentoo.svg" width="96" height="96" alt="Gentoo">
</p>

<h1 align="center">bonk-overlay</h1>

<p align="center">
  Gentoo overlay for Bonk.
</p>

<p align="center">
  <a href="https://github.com/FantasmaGlad/Bonk">Bonk</a>,
  <a href="https://bonk-os.app/install/">Install</a>,
  <a href="https://bonk-os.app/commands/">Commands</a>
</p>

<p align="center">
  <img src="docs/icons/gitlab.svg" width="16" height="16" valign="middle" alt="GitLab">&nbsp;Backup copy: <a href="https://gitlab.com/FantasmaGlad/bonk-overlay">gitlab.com/FantasmaGlad/bonk-overlay</a>
</p>

<p align="center">
  <a href="https://github.com/FantasmaGlad/bonk-overlay/actions/workflows/update.yml"><img src="https://github.com/FantasmaGlad/bonk-overlay/actions/workflows/update.yml/badge.svg?branch=main" alt="Ebuilds"></a>
</p>

## Install

Add the overlay once, with `eselect` from `app-eselect/eselect-repository`:

```bash
sudo eselect repository add bonk git https://github.com/FantasmaGlad/bonk-overlay.git
sudo emaint sync --repo bonk
```

| Package | Command | Requirements |
| :--- | :--- | :--- |
| <img src="docs/icons/bonk.png" width="20" height="20" valign="middle" alt="Bonk">&nbsp;**bonk-bin** | `sudo emerge --autounmask sys-apps/bonk-bin` | glibc&nbsp;2.17+, 2.27+ on riscv |
| <img src="docs/icons/bonk.png" width="20" height="20" valign="middle" alt="Bonk">&nbsp;**bonk-cli-bin** | `sudo emerge --autounmask sys-apps/bonk-cli-bin` | glibc or musl |
| <img src="docs/icons/bonk.png" width="20" height="20" valign="middle" alt="Bonk">&nbsp;**bonk** | `sudo emerge --autounmask =sys-apps/bonk-9999` | Rust&nbsp;1.89+ |

`bonk-bin` and `bonk-cli-bin` install the files of the latest release, on amd64, arm64, x86 (SSE2) and riscv. `bonk-cli-bin` is the command line only build. `bonk` is the live ebuild: it builds the main branch on the machine, and the `gui` USE flag adds the window.

The packages are keyworded for testing: `--autounmask` proposes the keyword change, `dispatch-conf` accepts it, then the same command installs.

## Switching packages

The three install the `bonk` command, so only one can be installed at a time:

```bash
sudo emerge --unmerge sys-apps/bonk-bin
sudo emerge --autounmask sys-apps/bonk-cli-bin
```

To go back, unmerge `bonk-cli-bin`, then install `bonk-bin`.

## License

MIT: [LICENSE](LICENSE). The logos of other projects belong to their owners; the use of the name and the logo of Bonk as a mark is [reserved](https://github.com/FantasmaGlad/Bonk/blob/main/docs/TRADEMARK.md).

Report a vulnerability as described in [SECURITY.md](docs/SECURITY.md). Contributions: [CONTRIBUTING.md](docs/CONTRIBUTING.md). Conduct: [CODE_OF_CONDUCT.md](docs/CODE_OF_CONDUCT.md).

## Related

| Repository | Website | Content |
| :--- | :--- | :--- |
| <img src="docs/icons/bonk.png" width="20" height="20" valign="middle" alt="Bonk">&nbsp;**[Bonk](https://github.com/FantasmaGlad/Bonk)** |  | application |
| <img src="docs/icons/bonk.png" width="20" height="20" valign="middle" alt="BonkWeb">&nbsp;**[BonkWeb](https://github.com/FantasmaGlad/BonkWeb)** | [bonk-os.app](https://bonk-os.app) | website |
| <img src="docs/icons/bonk.png" width="20" height="20" valign="middle" alt="bonk-catalog">&nbsp;**[bonk-catalog](https://github.com/FantasmaGlad/bonk-catalog)** | [catalog.bonk-os.app](https://catalog.bonk-os.app) | image catalog |
| <img src="docs/icons/linux.svg" width="20" height="20" valign="middle" alt="bonk-packages">&nbsp;**[bonk-packages](https://github.com/FantasmaGlad/bonk-packages)** | [packages.bonk-os.app](https://packages.bonk-os.app) | package repositories |
| <img src="docs/icons/homebrew.svg" width="20" height="20" valign="middle" alt="homebrew-bonk">&nbsp;**[homebrew-bonk](https://github.com/FantasmaGlad/homebrew-bonk)** | [packages.bonk-os.app](https://packages.bonk-os.app/#homebrew) | Homebrew tap |
| <img src="docs/icons/gentoo.svg" width="20" height="20" valign="middle" alt="bonk-overlay">&nbsp;**[bonk-overlay](https://github.com/FantasmaGlad/bonk-overlay)** | [packages.bonk-os.app](https://packages.bonk-os.app/#portage) | Gentoo overlay |
| <img src="docs/icons/bonk.png" width="20" height="20" valign="middle" alt="bonk-security">&nbsp;**[bonk-security](https://github.com/FantasmaGlad/bonk-security)** | [security.bonk-os.app](https://security.bonk-os.app) | security site |
| <img src="docs/icons/bonk-collaboration.png" width="20" height="20" valign="middle" alt="bonk-collaboration">&nbsp;**[bonk-collaboration](https://github.com/FantasmaGlad/bonk-collaboration)** | [docs.bonk-os.app](https://docs.bonk-os.app) | project documentation |
| <img src="docs/icons/discord.svg" width="20" height="20" valign="middle" alt="BonkDiscord">&nbsp;**[BonkDiscord](https://github.com/FantasmaGlad/BonkDiscord)** | [discord.bonk-os.app](https://discord.bonk-os.app) | Discord bot |
