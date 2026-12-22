# Accessibility

OSDF aims to be playable by as many people as possible while recreating the
keyboard-first ASCII/CP437 interface of classic *Dwarf Fortress* 0.47.05.
Accessibility is part of correctness: a barrier should be named and tracked,
not hidden behind the fact that the original interface had the same barrier.

## Current support

- The game is keyboard-first, with pause and one-step controls.
- The window is resizable, and the mouse wheel zooms the grid.
- The browser build needs no account and is silent; no information is carried
  by audio in that build.
- Development progress, definitions and known partial work are published in
  plain language on the project tracker.

## Known barriers

OSDF is unfinished, and the following barriers are known or expected:

- The fortress and menu screens are drawn as a dense glyph canvas. They are
  not currently screen-reader accessible.
- Meaning is often carried by glyph shape, position and colour together.
  There is no complete colour-blind palette or non-colour alternative for
  every state.
- Some creature and status indicators flash or alternate. There is not yet a
  complete reduced-flashing or reduced-motion option.
- The interface assumes a physical keyboard for many commands. Complete key
  remapping and full mouse or touch operation are not guaranteed.
- Small text, dense menus and long lists can be difficult at some window
  sizes, even with zoom.
- The browser build may behave differently with browser zoom, assistive
  technology and mobile input. Real-device mobile accessibility is not yet
  fully verified.

Where an accessibility option can be added without changing the default
genuine behaviour, that is preferred. Where parity and accessibility conflict,
the conflict should be documented and an option considered rather than the
barrier being silently accepted.

## Reporting a barrier

Please use the accessibility issue template. Include:

- what you were trying to do;
- the screen or control where the barrier occurred;
- your operating system, browser or Godot version;
- any assistive technology or input method involved, if you are comfortable
  sharing it;
- what happened and what would have helped.

Do not include medical details or other private information that is not
needed to describe the barrier. Screenshots are useful for visual barriers,
but a text description is enough to start.
