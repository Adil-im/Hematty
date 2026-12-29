
<div align='center'>

<img src="hematty-smaller-wordmark.svg" alt="hematty" width="300">

**A stupidly simple terminal emulator for MacOS, written in Blood.**

</div>



## How it works

The app lives in `hematty.blood`. 
It uses Blood's `pty` package to run your shell, `vt` to interpret terminal output, and `ui.terminal` for rendering and input handling.

Blood's `ui` library handles the window and graphics. On macOS, it uses AppKit, Metal, and CoreText. Hematty doesn't have its own rendering backend.


## Installation

You'll need macOS 15 or later and Clang 16 or later.

Install [Blood 0.0.25](https://github.com/anomalyco/blood/releases/tag/v0.0.25) and add `blood` to your `PATH`. Keep its `std-store` folder next to the compiler.

From the project directory:

```
make deps
make run
```
