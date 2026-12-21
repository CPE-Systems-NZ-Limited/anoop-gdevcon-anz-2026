# DevOps & Git for LabVIEW Development

Slides, speaker notes and live demos from **Anoop Nandakumar** ([CPE Systems NZ](https://www.cpesys.co.nz/)) at
**GDevCon ANZ #3**, Melbourne, 28 October 2026.

**[View the slides](https://cpe-systems-nz-limited.github.io/anoop-gdevcon-anz-2026/)** ·
[Speaker notes](https://cpe-systems-nz-limited.github.io/anoop-gdevcon-anz-2026/notes.html) ·
[How the deck is built](slides/README.md)

## What the talk covers

1. **Introduction:** a DevOps map for test systems: plan and track, version and review, build, test and deliver.
2. **The binary myth:** why binary VIs are a diff-tool problem, not a version-control problem.
3. **Git Flow for graphical developers:** `master`, `develop` and `feature/*` branches, and Git GUIs that help.
4. **Core tech:** `.gitattributes`, separate compiled code, LVCompare / LVMerge, TestStand 2025 Git integration.
5. **Real world:** lessons from moving 50 SVN repositories to Azure DevOps Git, and community talks to follow up.
6. **Takeaways:** five things you can start on today.

Every slide has a **Learn more** menu (top right, or press `L`) with further reading.

## What's in this repository

| Folder | What it is |
| --- | --- |
| [`slides/`](slides/) | The deck: [reveal.js](https://revealjs.com) and [Mermaid](https://mermaid.js.org), fully offline, no build step. |
| [`LabVIEW Demo Station/`](LabVIEW%20Demo%20Station/) | The LabVIEW project used for the live demos, including the Web Browser Front Panel Control that ran the slides inside LabVIEW. |
| [`.github/workflows/`](.github/workflows/) | GitHub Actions workflow that publishes `slides/` to GitHub Pages on every merge to `main`. |

### Run the slides yourself

Open `slides/index.html` in a modern browser, or run `python3 slides/serve.py --open`. Docker and LabVIEW
Web Browser control options are in [`slides/README.md`](slides/README.md).

### Run the live demos

Open `LabVIEW Demo Station/LabVIEW Demo Station.lvproj` and run *LabVIEW Demo Station.vi*. The demos shown in the
talk are under *2025 Q1 Features → Compare VI Improvements*, *2025 Q3 Features → Comparison Reports from CLI* and
*2026 Q1 Features → Web Browser Front Panel Control*.

## How this repository is run

The repository follows the Git Flow described in the talk: work happens on `feature/*` branches, merges into
`develop` through a pull request, and `develop` is released to `main` through a reviewed pull request. Merges to
`main` publish the slides.

## Credits and licence

This repository is a fork of [Darren Nattinger's LabVIEW Demo Station](https://github.com/dnattinger/labview-demo-station),
released under the [MIT License](LICENSE). The talk content in `slides/` is by Anoop Nandakumar, CPE Systems NZ.
reveal.js and Mermaid are vendored under their own licences in `slides/vendor/`.

---

## LabVIEW Demo Station
A general-use LabVIEW project to be used for LabVIEW demo stations, supporting both passive content (graphics, QR codes, etc.), as well as interactive content (editing/running VIs in the LabVIEW IDE).

### Supported version
The LabVIEW Demo Station works in **LabVIEW 2020** and later.

### Required dependencies
**No external packages or toolkits outside of core LabVIEW are required**.

### How to run the demo station
Pull down the repo (click the green **Code** button above and select **Download ZIP**). Unzip the file, then open and run *LabVIEW Demo Station.vi*.

### How to configure the demo station
Open *LabVIEW Demo Station.ini* to view and edit the various configuration settings for the demo station that can be used to customize its appearance and behavior without modifying any code.

### How to add your own demos
The LabVIEW Demo Station is fully plugin-based. You can add your own passive content and interactive content as desired, without making any changes to the demo station code. Follow these instructions:
1. Look through some existing demos to become familiar with their implementations. They are located in the *Demos* folder.
2. Make a copy of the *Demo Template* folder for your new demo. Place this copied folder in the appropriate subfolder of the *Demos* folder.
3. Rename the copied folder to match your demo name. For example, if you are demoing the 'Create While Loop Widget' feature, then you would rename the copied folder *Create While Loop Widget*.
4. Rename the demo VI in the copied folder to match your demo name, with a "demo_" prefix. So for the example in the previous step, it would be renamed *demo_Create While Loop Widget.vi*.
5. When implementing your demo VI, make sure that there is no extra whitespace on the edges of pasted images. Likewise, make sure that free labels are resized to fit the text with very little extra space on the sides. This will ensure that your demo VI is properly centered in the main demo station UI.
6. If your demo is going to include a "Try It" exercise, then perform the same rename operation on the "try_" VI. So for the example in the previous step, it would be renamed *try_Create While Loop Widget.vi*. If your demo is **not** going to include a "Try It" exercise, you can delete the "try_" VI in your copied folder.
7. Follow the instructions in the "demo_" and "try_" VIs to implement your new demo.
8. Assuming you followed the above steps correctly, your new demo should appear in the **Demos** list the next time you run the demo station.
