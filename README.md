# Assets

Wallpapers, avatars and other image files for my NixOS machines. It lives apart from the
config so the config repo stays small, and so these files are only transferred when they
change.

## What is in here

| Folder | What it holds | Size |
| --- | --- | --- |
| `Wallpapers/4k/` | 4K wallpapers (laptops, babylinux's desktop), sorted into the same season folders | 760 MB |
| `Wallpapers/3440x1440/` | Ultrawide wallpapers (linuxury's desktop), sorted into `Spring/`, `Summer/`, `Fall/` and `Winter/` | 648 MB |
| `Wallpapers/PikaOS/` | Wallpapers for alex's machines (child account, keep additions child-friendly), sorted into the same season folders | 184 MB |
| `Fastfetch/<user>/` | Images fastfetch picks from at random, one folder per user (`linuxury`, `babylinux`, `alex`) | 11 MB each |
| `Avatar/` | Profile photos for the three user accounts | 244 KB |
| `SteamGridDB/` | Custom Steam cover art and banners | 10 MB |
| `Minecraft/` | Launcher background art | 540 KB |

`Wallpapers/rename_wallpapers.sh` renames every image directly inside each size folder (not the season folders) to the numbered
scheme (`4k - 01.jpg`, `PikaOS - 02.png`, ...). Run it from inside `Wallpapers/`. It
renumbers all of them, so run `git status` afterwards to see what moved.

## Use

My NixOS config pulls this repo in as a flake input (`assets`, not a flake itself, just
files). Nothing needs cloning on the machines that use it: the files are fetched during
the rebuild and Home Manager links them. That also covers machines without git.

| Link | Points at |
| --- | --- |
| `~/Pictures/Avatar` | `Avatar/` |
| `~/Pictures/Fastfetch` | `Fastfetch/<user>/` |
| `~/Pictures/SteamGridDB`, `~/Pictures/Minecraft` | the folders of the same name |

Wallpapers are different: `~/Pictures/Wallpapers` is a normal, writable folder in each
user's home. At each rebuild, the wallpapers for that machine (`Wallpapers/4k`,
`3440x1440` or `PikaOS`) are copied into it if they are not there yet. So each user can
add, replace or delete wallpapers freely: files you added or changed are never
touched, and a repo wallpaper you deleted comes back at the next rebuild.

The other links point into the Nix store, so they are read-only. To add a wallpaper for
everyone, or change any other file:

1. Clone this repo where you edit (`git clone https://github.com/Linuxury/Assets.git ~/assets`).
2. Copy the file in, then `git add`, `git commit` and `git push`.
3. Run `nru`. It updates every flake input, including this one, and rebuilds.

A machine downloads the whole repo (about 1.7 GB) the first time, and again after each
change, so batch several files into one push.

## Adding files

- One image per file, and nothing over 100 MB (GitHub's limit for a single file).
- Use the numbered names inside `Wallpapers/<size>/` (`4k - 34.jpg`), so new files do not clash.
  Wallhaven downloads keep their `wallhaven-<id>` name, which leads back to the source page.
- The whole repo is about 1.7 GB. Replace a file rather than adding near-duplicates.

## License

No license is granted for the files in this repo. The avatars are personal photos, and
most wallpapers are the work of other artists, so none of it may be reused or
redistributed. The rename script (`Wallpapers/rename_wallpapers.sh`) may be reused freely.
