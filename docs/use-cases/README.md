# Homease UML Use Case Diagrams

These diagrams model actors and use cases—not screens, tables, or status-state machines. They include committed scope plus confirmed blueprint decisions and exclude optional and out-of-scope features.

Each `.puml` source is editable. Render SVG/PNG locally:

```bash
PLANTUML_JAR=/path/to/plantuml.jar bash render-diagrams.sh
```

- Sources were validated and rendered using PlantUML with Smetana layout (`!pragma layout smetana`).
- The complete review ZIP includes pre-rendered SVG and PNG files.
- Reviews extend booking history only under Completed/no-review conditions; cancellation similarly applies only to allowed states.
- Provider contact fields are only visible during Accepted. No-show is a separate strike flag, not a status.
- Verification approval and rejection include deletion of the private document. Admin monitoring does not grant arbitrary booking-status edits.
