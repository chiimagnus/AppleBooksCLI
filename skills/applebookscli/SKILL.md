---
name: applebookscli
description: Read, export, and safely manage Apple Books library, reading progress, EPUB content, annotations, collections, and backups with the local CLI.
license: AGPL-3.0-only
metadata:
  repository: "https://github.com/chiimagnus/AppleBooksCLI"
  language: "en"
---

# AppleBooksCLI

Use the actual installed `applebookscli --help` to discover capabilities and inspect
the advertised command-specific help before execution. Do not infer capabilities
from a newer repository version or probe unadvertised help flags.

- Resolve exact book, annotation, collection and backup identities through the CLI;
  never guess a local primary key from a numeric-looking stable identity.
- Consume structured output and returned cursors as documented by the executable.
  Stop when the request is satisfied; export for complete artifacts.
- Obtain authorization for changes and recovery. Never directly edit Books databases,
  bypass DRM or force iCloud hydration.
- Treat local commits and cloud acknowledgement as distinct outcomes. Follow the
  installed CLI's write, batch, sync and operation-history guidance. Verify actual
  state before retrying an uncertain or partial mutation; never blindly replay it.
- Use capability diagnosis for genuine access failures, not normal empty results.
  Verify generated files and preserve unrelated books and user notes.
