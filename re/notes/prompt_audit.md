# UI prompt audit (2026-12-18)

Audited every modal/prompt in the reconstruction against the original wait and
choice helpers (`0x1218:0x0DEF`, `0xA7E:0x78A`, `0xA7E:0x906`,
`0xA7E:0xBA9`, `0x1218:0x0D94`) and their callers.

## Shared original prompt semantics

* **Generic Yes/No widget** (`0x1218:0x0DEF`): Left/Y/y select Yes, Right/N/n
  select No, Up/Down do nothing, Esc cancels, and any other key (Enter, Space,
  letters) confirms the current selection.  Initial selection is passed by the
  caller (quit confirm/erase-all No; play instructions No; play again Yes).
* **DS:0x864 wait prompts** (`Esc, CR, Space`): wait helper `0xA7E:0xBA9`
  coerces left-button release (event type 2) to Space `0x20`, so a left click
  behaves like Space/Enter in these prompts.  Other keys are ignored.
* **DS:0x801 wait prompts** (`0xFD, CR, Esc`): used after deleting the last
  entry in a Hall-of-Fame mode; keyboard Space and left-click (coerced Space)
  are ignored.  Enter accepts the empty list/saves; Esc cancels.
* **Modal text boxes** use flag `0xC3`/`0x46` and wait on DS:0x864; they
  ignore unrelated keys.

## Prompt-by-prompt verification

| Prompt / screen | Original | Reconstruction behavior |
|---|---|---|
| Startup version page | any key after animation or 300 PIT ticks | matches; key during animation deferred |
| Title `Press a key for Muncher Menu` | any key -> 16-transition exit; mouse click immediate menu | matches |
| Main menu | list widget: Enter activates, Esc -> attract/demo, Space ignored | matches |
| `Do you want instructions?` | No/other -> mode select; Yes -> 5 instruction pages -> mode select; Esc -> main menu | matches (fixed No path) |
| Instructions pages | Space/Enter/left-click next page; Esc -> main menu | matches |
| Info pages from menu | Space/Enter/left-click next; Esc -> menu | matches |
| Mode / Hall select | Enter activates; Space ignored; Esc menu; single enabled mode auto; zero returns menu; remembers mode | matches |
| Hall of Fame footer | DS:0x864 (Esc/Enter/Space/left-click) | matches |
| Play again? | generic Yes/No, initial Yes; Esc/No -> menu, Yes -> restart | matches |
| Quit confirmation | generic Yes/No, initial No, drawn over board or explanation modal | matches; cancelling over explanation modal now also returns from modal (`0x109CD`) |
| Wrong-answer / eaten modal | Space/Enter/left-click dismiss; Esc opens quit confirm | matches; mouse hits quit confirm first when stacked |
| Options / Difficulty lists | Enter activates, Space ignored, Esc back | matches |
| Set Content main table | arrows/Space editing, Enter validate/accept, Esc revert | matches |
| Set Content range errors / no-games / ops errors | DS:0x864 modal; Esc/Enter/Space/left-click dismiss | matches (mouse added) |
| Set Content max multiplier confirm | DS:0x864: Esc back to input, Enter/Space/left-click commit | matches (Space/mouse commit fixed) |
| Set Content operations list | arrows/Home/End/digits nav, Space toggle, Enter validate, Esc cancel | matches |
| Set Content F1 help | two pages; Esc closes, Space/Enter/left-click advances | matches (mouse added) |
| Erase Hall of Fame select | Enter or Space activates, Esc back | matches |
| Erase All confirmation | generic Yes/No initial No | matches |
| Erase mode entries | Up/Down/Home/End/digits; Space/0xFB delete; Enter save; Esc cancel | matches |
| Erase mode initial empty | message + DS:0x864 wait; Space/Enter/Esc/left-click returns and saves | matches (fixed Space/mouse) |
| Erase mode after deleting last entry | new message + DS:0x801 wait; Space/left-click ignored; Enter saves empty, Esc cancels | matches (fixed save-on-Enter/display/wait) |
| Password editor | text entry; Enter commits empty/password+hint; Esc cancel; hint cancel quirk | matches |
| Password gate wrong-password modal | DS:0x864 wait; Esc/Enter/Space/left-click dismisses | matches (mouse added) |
| Joystick Calibrate attach/steps | DS:0x864 wait; Esc/Enter/Space/left-click; step 5 Esc commits runtime bits without save | matches (mouse restored) |
| Config save-error dialog | any key dismisses; mouse hidden | matches; mouse ignored while shown |
| Name entry | text input; Enter or Esc inserts (empty => The Unknown Muncher) | matches |
| Title/sound error bells and menu hotkeys | Alt+S/M/P routing | unchanged verified earlier |

## Fixes applied during this audit

* Restored mode-select path when declining instructions.
* Cancelling a quit confirmation opened over the explanation modal now
  dismisses the modal too, and mouse hit-testing checks quit confirm first.
* Fixed Set Content max-multiplier confirmation to accept Space/mouse click.
* Added left-click-as-Space handling for DS:0x864 prompts (Info, Hall,
  calibration, password rejected, content error/help/confirm).
* Corrected empty erase-mode waits: initial empty uses DS:0x864; post-delete
  empty uses DS:0x801 and saves on Enter, cancels on Esc.
* Ignored mouse while the save-error dialog is visible.
