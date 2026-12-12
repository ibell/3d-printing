# Spinner candle adapter

Holds a thin Hanukkah candle (about 5/16" at the base, tapering up) in a German
Christmas spinner (pyramid) made for fatter candles. Print one per candle cup.

![adapter](docs/renders/adapter.png) ![section](docs/renders/section.png)

| File | Print | Notes |
|---|---|---|
| `stl/spinner_candle_adapter.stl` | collar down, as exported | no supports |

- **Plug:** a cone, Ø10 mm at the tip to Ø14 mm under the collar, 14 mm long. The
  spinner's cup flares outward going up, so the cone wedges in wherever its
  diameter matches the cup.
- **Collar:** Ø15.5 × 2 mm, a small lip on the cup's rim (`collar_d = 0` for none).
- **Bore:** 10 mm deep, Ø9.6 at the mouth narrowing to Ø8.6, with four 0.3 mm crush ribs
  that bite into the wax. Push the candle in with a slight twist.

## Fit parameters

The spinner cup sizes are guesses. In the top block of `spinner_candle_adapter.scad`:

- `plug_d_bot`, `plug_d_top`, `plug_h`: set these so the cup's mouth diameter falls
  between the two plug diameters.
- `rib_h` (0.45): raise if the candle is loose, lower if it won't go in.
- `bore_d_top`, `bore_d_bot`, `bore_dep`: the candle socket.

## Heat

PLA softens around 60 °C. Snuff the candles before they burn down to the collar, or
print in PETG or ASA for more margin.

## Rebuilding the STL

```sh
openscad -o stl/spinner_candle_adapter.stl spinner_candle_adapter.scad
```
