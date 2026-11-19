# Spacing and Responsive Layout

- Prefer `Gap` for vertical and horizontal spacing. In the source project it is the dominant spacing primitive by a large margin.
- Do not use `SizedBox` as the default spacing tool. Keep `SizedBox` for explicit width/height constraints, fixed wrappers, image bounds, button bounds, or layout placeholders.
- Use responsive numeric helpers like `.sw` and `.sh` when a measurement should scale from the design artboard, especially for larger paddings, hero spacing, and screen-proportional layout.
- Keep page layouts simple and readable: shared wrappers, `SingleChildScrollView` or shared scrollers when needed, then `Column`/`Row` with `Gap`-based rhythm.
- Prefer consistent outer padding and spacing systems instead of one-off magic numbers scattered through the tree.
