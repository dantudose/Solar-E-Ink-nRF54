# Case, stand and hold-down bar

| File | Part | Print |
| --- | --- | --- |
| `solar_eink_case_v2_nrf54_r3.stl` / `.step` | Case, 102.7 x 86.3 x 10.1 mm | once, display bezel on the bed |
| `solar_eink_pcb_hold_down_nrf54.stl` / `.step` | Hold-down bar, 41.5 x 4.3 x 2.6 mm as it lies on the bed | twice, flat, keys up |
| `solar_eink_stand_nrf54_r2.stl` / `.step` | Stand, 61.1 x 35.1 x 5.2 mm | once, flat bottom on the bed, no supports |

![The device on its stand](../Images/renders/render-front.jpg)

## Printing

Use PETG if you can: it is tougher than PLA and less likely to crack open. Print at 0.2 mm layers with at least 3 perimeters and at least 4 top layers.

The stand needs one pause, at **2.8 mm**, to drop in its magnets: two stacked 3 x 1 mm disc magnets in each of the two pockets. In the slicer preview, check that the pockets are open at the pause and that the next layer closes them. The case and the bar need no pause.

## Magnets

Six 3 x 1 mm disc magnets: four in the stand, two in the case. A magnet sealed the wrong way round repels, and the stand would have to be printed again, so mark them first:

1. Stack all the magnets into one column and put a marker dot on the top face of each, so that all the dots are the same pole.
2. **Stand:** at the pause, drop two magnets into each pocket, dots up.
3. **Case:** the two holes in the bottom wall open towards the inside. Check each magnet on the finished stand first: set it on the slot floor above a stand magnet and it snaps on with its undotted face down. Push it to the bottom of its hole with the dot facing the inside of the case and fix it with a drop of glue. Before the glue sets, put the case in the stand to confirm that both ends pull down.

## Assembly

1. Glue the two magnets into the case.
2. Put the display, the three button caps and the board into the case. The opening between the two panel lips is 0.24 mm narrower than the board, so the board goes in at an angle, one long edge first.
3. Drop one hold-down bar onto each short edge of the board, with its dovetail keys in the keyways of the side wall. The second bar is the same part turned half a turn.
4. With its two wires already soldered to the board, push the solar panel in under the two lips. It rests just above the bars and keeps the board down.

## Child safety

The stand's magnets are fully enclosed in plastic. The case's magnets sit behind 0.5 mm of plastic on the outside and can be reached only from the inside of the case, which the solar panel closes. A determined person with tools can still break a printed part, so keep the device where young children cannot chew on it.
