# Homease design system

Mode: Operate.

Physical scene: a customer books from an Android phone indoors; a provider checks requests between jobs; an admin reviews verification on a desktop in daylight. The surface is light, with a quiet cool ground and high text contrast.

## Direction

Calm glass Operate UI. Translucent panels, soft full borders, and gentle elevation. One teal accent for primary actions and current state. No purple gradients, no emoji icons, no decorative charts.

## Tokens

Spacing and sizes follow the 8-point grid: 8, 16, 24, 32, 40, 48.

| Token | Value | Use |
| --- | --- | --- |
| `--bg` | `#E4EEEF` | Page ground |
| `--glow` | `#C5DDD9` | Ambient background light |
| `--ink` | `#142126` | Primary text |
| `--muted` | `#3A4E55` | Secondary text, still above 4.5:1 |
| `--primary` | `#0D5F5C` | Primary button, verified, Accepted |
| `--on-primary` | `#FFFFFF` | Text on primary |
| `--cta` | `#9A4524` | Destructive or reject only when needed |
| `--glass` | `rgba(255,255,255,0.78)` | Cards and panels |
| `--border` | `rgba(20,33,38,0.14)` | Soft full border |
| `--pending` | `#8A5A12` | Pending chip |
| `--danger` | `#9B2C2C` | Error and reject |

Type scale: 12, 14, 16, 20, 24, 32. Body is 16. One family: Segoe UI.

## Components

- Button: 48 high, 16 radius, primary fill or glass secondary.
- Card: glass fill, 1px full border, 16 radius, 16 padding.
- Status chip: 32 high, 16 horizontal padding, text label plus color.
- Icon: one outline SVG set, 24 stroke 1.75.
- Input: 48 high, visible label above the field.

## Layout

Customer and provider screens are 390 wide phone frames. Admin screens are 1280 wide desktop frames. Touch targets are at least 44 by 44. No horizontal scroll.
