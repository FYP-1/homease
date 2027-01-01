# Homease design system

Mode: Operate.

Physical scene: a customer books from an Android phone indoors; a provider checks requests between jobs; an admin reviews verification on a desktop in daylight. The surface is light, with a mint page ground, forest-green headers, and high text contrast.

## Direction

Marketplace Operate UI. Soft mint ground, deep forest-green header, solid white rounded cards, and a warm orange accent for selected states and small actions. Primary buttons stay forest green. No frosted glass, no purple gradients, no emoji icons, no decorative charts.

Inspiration, not copies: tubik “Home Care Service App” for color, greeting, pill search, category tiles, and pill nav; Fresha home for location-first discovery and scanable provider cards. Homease keeps English, PKR prices, a verified chip, four service types, and request-then-accept booking.

## Tokens

Spacing follows the 8-point grid: 8, 16, 24, 32, 40, 48.

| Token | Value | Use |
| --- | --- | --- |
| `--bg` | `#E7F3EA` | Page ground |
| `--header` | `#1B4332` | Forest header and admin sidebar |
| `--header-ink` | `#F4FBF6` | Text on forest |
| `--header-muted` | `#C5D9CC` | Secondary text on forest |
| `--ink` | `#14241C` | Primary text |
| `--muted` | `#2F453C` | Secondary text, above 4.5:1 on mint and white |
| `--primary` | `#1B4332` | Primary button, verified, Accepted |
| `--on-primary` | `#FFFFFF` | Text on primary |
| `--accent` | `#C2410C` | Selected category, active chip, small highlight |
| `--accent-soft` | `#FFEDD5` | Selected tile wash |
| `--card` | `#FFFFFF` | Cards and panels |
| `--border` | `rgba(20, 36, 28, 0.12)` | Soft full border |
| `--pending` | `#8A5A12` | Pending chip |
| `--danger` | `#9B2C2C` | Error and reject |
| `--ok` | `#1B4332` | Accepted and verified |

Type scale: 12, 14, 16, 20, 24, 28. Body is 16. One family: Segoe UI.

## Components

- Button: 48 high, 16 radius, forest fill or white secondary with full border. Reject uses danger fill plus the word Reject.
- Card: solid white, 20 radius, light offset shadow, 16 padding. No frost, no blur.
- Status chip: 32 high, text label plus color. Orange is never the only status signal.
- Icon: one outline SVG set, 24 stroke 1.75. Active nav uses a filled icon.
- Input: 48 high, visible label above the field. Search uses a pill field.
- Avatar: initials on a tinted circle. No real personal photos.
- Category tile: white card, outline icon, label. Selected tile uses orange border, orange-soft fill, and the word selected in the accessible name.
- Bottom nav: pill bar, three destinations already in the inventory: Search, Bookings, Alerts. Active item has a filled icon and forest fill.

## Layout

Customer and provider screens are 390 wide phone frames. Admin screens are 1280 wide desktop frames with a forest sidebar and denser tables. Touch targets are at least 44 by 44. No horizontal scroll.

Search is the customer discovery screen. It shows area, pill search, four category tiles, sort, then provider cards. There is no separate Home inventory item.

Provider Pending view hides full address and phone until Accepted. CNIC images are demonstration placeholders only.
