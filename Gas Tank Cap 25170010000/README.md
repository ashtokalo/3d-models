# About This Model

I designed this replacement fuel tank cap (OEM part number 25170010000, commonly used on NGP / T475 / T6 engines) for my own DDE LM 46-60D lawnmower after the top of the original cap snapped off and got lost, leaving only the threaded ring behind.

I took caliper measurements from the remaining ring and the tank neck, recreated the trapezoidal thread (about 45x3 mm), reinforced the top wall so it won't fail the same way again, and added an internal relief chamber so the original rubber breather gasket works properly without being pinched.

## Result

<img src="./images/2axc-Fmz.jpeg" alt="Cap on Gas Tank" width="300">
<img src="./images/DJijK6-O.jpeg" alt="Open Cap" width="300">

It screwed onto the tank smoothly on the first try and is currently working great. Since many Chinese lawnmowers, trimmers, and tillers share similar tank threads, if you have a slightly different tank neck, you can easily customize the dimensions directly with [OpenSCAD](https://openscad.org/) locally or online at [MakerWorld](https://makerworld.com/ru/models/3910809-dde-lm-46-60d-gas-tank-cap-part-number-25170010000#profileId-4541820). Hope someone else finds it useful!

## My Print Settings & Test Result

* Printer: Qidi Q2
* Filament: Bestfilament PETG
* Print Time: ~42 minutes
* Orientation: Top face down on the build plate, threads facing up
* Supports: None required
* Walls & Infill: 5 perimeters, 15% infill
* Layer Height: 0.20 mm

## Customization & Material Notes

* Gasket: Designed to reuse the original rubber breather gasket (Ø 41.8 mm × 2 mm).
* Thread Fit: The default script includes a 0.35 mm clearance for 3D printing tolerances. Adjust the clearance parameter if your printer runs tighter or looser.
* Filament Choice: While PETG works well as a quick replacement (especially with the original rubber gasket taking the brunt of the fuel contact), PA (Nylon), PP, or ASA are recommended for long-term chemical resistance to gasoline vapors.

