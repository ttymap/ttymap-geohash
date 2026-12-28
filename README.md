# ttymap-geohash

[xkcd #426](https://xkcd.com/426/) geohashing for [ttymap](https://github.com/Kohei-Wada/ttymap):
the day's random point in a 1°×1° graticule, from the Dow Jones opening at
geo.crox.net.

Open the palette with `:` and run:

- **Geohash today (your graticule)**: today's point in the graticule you are
  in, found from your IP address.
- **Geohash in map-center graticule (date)**: any date's point in the
  graticule at the map's center.

The map flies to the point and marks it, draws the graticule, and a window
gives the point and the Dow Jones value it came from, and your distance
once ttymap knows where you are.

The commands have no keys of their own. To run one with a key, bind it to its id,
`geohash_today` or `geohash_center`, in your `init.lua`:

```lua
ttymap.keymap.set("geohash_today", "u")
ttymap.keymap.set("geohash_center", "U")
```

![The point for 2026-12-18 west of Tokyo](assets/geohash.png)

## Install

ttymap fetches this plugin by default, at the tag it names, so there is
nothing to do; ttymap 0.13.0 and earlier ship their own copy. It needs
ttymap 0.10.0 or later (`ttymap-version`).

To turn it off, declare it disabled in your `init.lua`:

```lua
require("ttymap.pack").setup({
    { "ttymap/ttymap-geohash", enabled = false },
})
```

## Tests

`ttymap test` (ttymap v0.16.0 or later) checks the algorithm against published points,
and that each command runs on the key bound to its id.

## License

Dual-licensed under either of

- Apache License, Version 2.0 ([LICENSE-APACHE](LICENSE-APACHE) or <http://www.apache.org/licenses/LICENSE-2.0>)
- MIT license ([LICENSE-MIT](LICENSE-MIT) or <https://opensource.org/licenses/MIT>)

at your option.
