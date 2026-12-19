# Text entry box audit (2026-12-18, revised for text-before-Escape)

Audited every original text-entry field against the PCX Text input widget
`0x13C8:0x0262` (`0x13EE2`), field creation `0xA7E:0x02E3`, and the numeric
entry helper `0x141E:0x0DB7` (`0x14F97`).  The audit specifically tested the
case where the player types characters and then presses Escape.

## Critical detail: field flag `0x80`

`0x13EE2` checks `byte [field+0x14] & 0x80`:

* **Bit `0x80` clear** (`0x2A`): each typed character writes directly into the
  destination buffer.  Escape leaves the typed text in that buffer.
* **Bit `0x80` set** (`0xFF`): editing happens in the widget's local display
  buffer; it is copied back to the destination buffer only when Enter is
  accepted (`0x1419B`).  Escape returns immediately at `0x141D8` without
  copying, so the destination keeps its pre-entry contents.

The game's name, password, hint, range and max-multiplier descriptors all use
`0xFF` (bit `0x80` set).  The password-gate descriptor uses `0x2A` (bit `0x80`
clear), but its local buffer is discarded when the screen returns.

## Escape behavior with typed text

| Entry surface | Original with typed text before Esc | C behavior |
|---|---|---|
| Hall-of-Fame name entry (`0xC62E` / `0xC8D3`) | Caller clears output buffer, input widget keeps typed text local and does not copy on Esc; empty result falls back to `The Unknown Muncher` | Fixed: Esc clears typed `g_name_input` before commit, inserting `The Unknown Muncher`; Enter still commits typed name |
| Password editor password field (`0xEA21`) | Descriptor flag `0x80`; typed password is discarded by widget, caller restores old working strings from config and returns changed=0 without saving | Fixed: Esc restores old draft strings, clears hint-edit stage, returns Options item 4, no save |
| Password editor hint field (`0xEA21`) | Typed hint is discarded by widget; caller restores old working password+hint but returns changed=1, so caller saves unchanged config | Restores old strings, saves unchanged config, returns Options item 4 |
| Password gate (`0xECC4`) | Descriptor flag `0x80` clear so typed text modifies the local field buffer, but Escape returns 0 and the local frame/buffer is discarded | Fixed: Esc clears `g_pw_attempt` and returns to main menu preserving menu selection |
| Password rejection modal | Esc dismisses modal; input buffer is cleared and prompt redraws | Clears rejection/attempt, stays in prompt |
| Content range lower input (`0x141E4` / `0x14F97`) | Numeric widget discards typed digits on Esc (flag `0x80`), helper clears destination and returns -1; range dialog cancels without changing config | Fixed: clears `g_content_input`, closes dialog, preserves old range |
| Content range upper input | Same cancellation; pending lower value was only local and is discarded | Fixed: clears input, closes dialog, old range unchanged |
| Numeric validation error modal | Esc dismisses modal, helper clears field and re-prompts same stage | Clears error/input, keeps dialog and same stage |
| Content max-multiplier input (`0x15228`) | Flag `0x80` widget discards typed number on Esc; helper returns -1; dialog closes without changing config | Fixed: clears input, restores old max, closes dialog |
| Max-multiplier confirmation | Esc returns to the now-empty numeric input stage | Clears input, returns to input substage; old value still unchanged |
| Content F1 help | Esc closes from either page | Closes help dialog |

## Code and test updates

* `ST_NAME_ENTRY`: Escape discards typed text (default Unknown name).
* `ST_OPT_PASSWORD`: Escape restores both old draft buffers and clears the
  hint-edit state; hint-cancel still saves unchanged config.
* `ST_OPT_PASSWORD_PROMPT`: Escape clears the typed attempt.
* Content range and max-multiplier input: Escape clears `g_content_input`.
* `test_text_entry_escape_audit` now types into every field before Escape and
  checks config/draft/buffer outcomes (UI suite 783 checks).
