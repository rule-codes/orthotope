# orthotope

Use this package when you need an axis-aligned box in any fixed number of dimensions, stored as a center and non-negative half extents, and want to test points against it or read off its corners without committing to a coordinate frame.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/orthotope", branch: "main")`
- `.product(name: "Orthotope", package: "orthotope")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Orthotope` (library)

## Traits

- `Boundary`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Orthotope

- `Orthotope` (struct)
- `Orthotope.Hypercube` (struct)
