## Compilation directives
- rg-asm main.s util.s                           # assemble and link → MAIN.PRG
- rg-asm --obj player.s                          # emit relocatable object for C linkers
- rg-asm game.s --listing                        # per-instruction cycle timing & metrics
- rg-asm falcon_game.s                           # 680x0 + inline Falcon DSP mixed-mode

## Issues
- https://www.atari-forum.com/viewtopic.php?p=508229
- https://rg.atari.org/issues/
