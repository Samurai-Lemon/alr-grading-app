# G.R.A.C.E.

**Grading Registry for Archived Card Evaluation**: the Grading Terminal from [alrinitiative.com/label-creator](https://alrinitiative.com/label-creator) as a desktop app for Mac and Windows. Make ALR grading labels at exact slab size (2.65 × 0.78 in) and save them as Cricut-ready SVG files straight into a folder you choose.

It was called ALR Grading up to version 0.8.0. Names people don't see kept the old one, so sign-ins, settings and links still work: this repo, the app's id (`com.alrinitiative.grading`), `alr-grading.exe` and the `Documents/ALR Labels` folder. Grades, reports and certificates still say ALR Initiative Grading: that's who grades the card, and this is the app it's done in.

## Updating the label design

The editor, styles and label script are copied from the website so both stay identical:

```sh
cd ../alr-archive && npx quartz build     # build the site
cd ../alr-grading-app && npm run sync     # copy the Grading Terminal into src/
```

App-only parts: `src/shell.html` (window layout and Save To bar), `src/app.js` (saving), `src-tauri/` (native app).

## Building

```sh
npm install
npm run dev      # run the app locally
npm run build    # make GRACE.app / .dmg (or the Windows installer on Windows)
```

Releases: push a tag like `v0.1.0` and GitHub Actions builds the Mac (Apple Silicon and Intel) and Windows downloads and publishes them as a GitHub Release. The fixed-name downloads are published as `GRACE-…` and also as `ALR-Grading-…`, which the website's download buttons use.

Coming from ALR Grading: on Windows the installer takes the old app away (`src-tauri/windows/hooks.nsh`, and the `.msi`'s `upgradeCode`, which is the old app's on purpose). On a Mac, both stay until the old one is put in the Trash.

## First launch (unsigned builds)

- **Mac:** open the app once, click **Done** on the warning, then System Settings › Privacy & Security › **Open Anyway**. Builds are ad-hoc signed (`signingIdentity: "-"`); without that, macOS reports a downloaded app as "damaged".
- **Windows:** More info › Run anyway.
