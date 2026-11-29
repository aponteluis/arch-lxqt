# daw

Everything I use to make music here, and my system says yes. REAPER with Linux-native plugins, sampled guitars, OpenUtau for vocals and future plugins that I'll mention here.

## Plugins

Optional, kept apart from the system list in `packages/music.txt`; so, if you want it, install them:

```
sudo pacman -S --needed - < packages/music.txt
```

| Plugin | Package | Type |
|---|---|---|
| REAPER | `reaper` | DAW |
| Realtime audio group | `realtime-privileges` | system |
| Surge XT | `surge-xt-vst3` | VST3 |
| sfizz | `sfizz-vst3` | VST3 |
| Guitarix + Gx amps/pedals | `guitarix` `gxplugins.lv2` | LV2 |
| x42 | `x42-plugins-lv2` | LV2 |
| Dragonfly Reverb | `dragonfly-reverb` | LV2, VST3 |
| LSP | `lsp-plugins-lv2` | LV2 |
| qpwgraph | `qpwgraph` | app |

## Low-latency audio

The `pipewire` package holds `.config/pipewire/jack.conf.d/latency.conf`: buffer 256, sample rate 48000.

```
sudo usermod -aG realtime $USER
```

Log out and in. `ulimit -r` prints `98`.

## REAPER

- Preferences → Audio → Device: **JACK**
- Preferences → Plug-ins → VST: `~/.vst;~/.vst3;/usr/lib/vst;/usr/lib/vst3`, then Re-scan

### chmaha JSFX packs

REAPER stopped shipping these JSFX ports in 7.84, so they come from chmaha's releases. I often check if he uploads new ones and install them.

```
mkdir -p ~/Downloads/chmaha && cd ~/Downloads/chmaha
curl -fsSL 'https://api.github.com/repos/chmaha/DSP-Ports-JSFX/releases?per_page=50' \
  | grep -o 'https://[^"]*\.ReaperPkg' \
  | awk -F/ '{n=$NF; sub(/-[0-9.]+\.ReaperPkg$/,"",n)} !seen[n]++' \
  | xargs -n1 curl -fLOs
```

Drag each `.ReaperPkg` onto REAPER, restart it, then check:

```
ls ~/.config/REAPER/Effects/"DSP to JSFX/Plugin Ports"/*.jsfx | wc -l
rm -r ~/Downloads/chmaha
```

## SFZ guitars

```
git clone --depth 1 https://github.com/sfzinstruments/karoryfer.emilyguitar ~/Music/sfz/karoryfer.emilyguitar
git clone --depth 1 https://github.com/sfzinstruments/karoryfer.shinyguitar ~/Music/sfz/karoryfer.shinyguitar
```

Load them with sfizz on a track. Emily is acoustic, Shiny is electric (its `.sfz` files are in `Programs/`). The Ovation guitar has no download, I only have it in my backup (best acoustic guitar yet that I found).

## OpenUtau + Teto English

```
flatpak install flathub com.openutau.OpenUtau
```

Teto English: `TETO-English-150401.zip` from https://kasaneteto.jp/utau/, OpenUtau → Tools → Install Singer (Shift-JIS), phonemizer EN X-SAMPA. That'll work.


## Not in this repo

`~/.config/REAPER` is 2 GB, all of it the JSFX packs, and `reaper.ini` is mostly window positions (I didn't config anything yet). The guitars and the voicebank must be downloaded, they're not stored here!
