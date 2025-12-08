# BD-JB-1252
BD-JB for up to PS4 12.50 - 12.52  
~~This might be the exploit that was reported by TheFlow and patched at 12.52~~  
Nope TheFlow just confirmed this is not his exploit.  

Just take my early Christmas gift :)  

No this won't work at PS5.  

You need to turn off **"Disable Pop-ups while playing video"** on notification setting to get notification.  

---

## Poops Exploit (Firmware 12.02 - 12.52)

---

### 1. Release Contents

You will find **ISO** in the release:

* **`Poops.iso`** — Contains the Poops JAR payload built in.

  * Automatically loads `payload.bin` in USB and copies it to `/data/payload.bin`.
  * BinLoader always listens to 9020 regardless of whether `payload.bin` is found or not.

---

### 2. Preparing Your USB

* Format as **exFAT** or **FAT32**.
* Place your homebrew enabler payload (e.g. GoldHEN, ps4-hen) at the root and rename it to `payload.bin`
* For `Poops.iso`: payload.bin will be loaded automatically.

---

### 3. PS4 Settings

* **Enable HDCP** in Settings (required for Blu-ray playback).
* If Blu-ray playback is **not yet activated** which can happen if you are using blu-ray disc for the first time:

  * **Disable Automatic Updates** first to avoid firmware upgrades.
  * Connect to the internet once to activate it.

---

### 4. Running the Exploit

**Step-by-step:**

1. Insert the **USB drive first**.
2. Insert the **Blu-ray disc** (burned with `Poops.iso`).
3. Wait for payload delivery:

   * With **Poops.iso**: payload.bin loads from USB → /data/payload.bin (If USB is not plugged in)
4. If exploit fails → **Restart the PS4** before retrying.

   * Do **not** simply reopen the BD-J app — stability will drop.

---

### 5. Logging (Optional)

* BD-J app logs are sent over network.
* Use **RemoteLogger**:

  * Server listens on port **18194**.
  * Run `log_client.py` first, then launch the BD-J app.

---

### 6. Burning the Blu-ray ISO

* **Windows**: Use **[ImgBurn](https://www.imgburn.com)**.
* **Linux**: Use **[K3b](https://apps.kde.org/k3b)**.
* **macOS**: Use **[BD-SimpleBurn](https://github.com/C4ndyF1sh/BD-SimpleBurn)**.
---

### 7. Summary Table

| ISO Type               | What it Does              | Ports Used           | Payload Behavior                                            |
| --------------------- | ------------------------- | ------------------- | ---------------------------------------------------------- |
| Poops.iso             | Built-in Poops JAR payload | 9020 (if bin missing) | Loads `payload.bin` inside USB → `/data/payload.bin`         |

---

### 9. Compilation Recommendation

Use john-tornblom's [BDJ-SDK](https://github.com/john-tornblom/bdj-sdk) and [ps4-payload-sdk](https://github.com/ps4-payload-dev/sdk) for compiling.  
Required rt.jar and bdjstack.jar are under PS4's /system_ex/app/NPXS20113  
Replace the BDJO file in `BDMV` when building.  

---

### 10. Credits

* [**TheFlow**](https://github.com/theofficialflow) — [BD-JB](https://github.com/TheOfficialFloW/bd-jb) and [__sys_netcontrol](https://gist.github.com/TheOfficialFloW/7174351201b5260d7780780f4059bebf) (Poopsploit) exploits.
* **abc** — Lapse kernel exploit and AIO fix.
* **[John Törnblom](https://github.com/john-tornblom)** — [BDJ-SDK](https://github.com/john-tornblom/bdj-sdk) and [ps4-payload-sdk](https://github.com/ps4-payload-dev/sdk) used for compilation.
* [**Gezine**](https://github.com/gezine) — [BD-JB-1250](https://github.com/Gezine/BD-JB-1250):  Lapse and AIO fix PS4 implementation.
* [**15432**](https://github.com/15432) — [HenLoader_LP](https://github.com/GoldHEN/henloader_lp): Poopsploit PS4 implementation.
* [**Kimari**](https://github.com/kimariin) — [BlueLoader](https://github.com/kimariin/BlueLoader): BDJ build environment.
* [**sleirsgoevy**](https://github.com/sleirsgoevy) — [bdj-doom](https://github.com/sleirsgoevy/bdj-doom): Java console.
* [**SiSTRo**](https://github.com/SiSTR0) — [GoldHEN](https://github.com/GoldHEN): [GoldHEN v2.4b18.7](https://ko-fi.com/s/5d29f9e29c).

---
