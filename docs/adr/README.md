# Architecture Decision Records

Decisions in `docs/adr/` use sequential numbering (`0001-slug.md`, `0002-slug.md`, ...).

Record an ADR only when all three hold:
1. **Hard to reverse**: changing course later carries meaningful cost.
2. **Surprising without context**: a future reader would ask why it was built this way.
3. **The result of a real trade-off**: genuine alternatives existed and one was chosen for specific reasons.

When a decision changes, write a new ADR listing the superseded approach under **Considered Options** and delete the old file.

## Index

- [0001 — On-disk bundle metadata reading, dual identity matching, and bundle ID self-healing](./0001-on-disk-bundle-metadata-and-dual-identity-matching.md)
