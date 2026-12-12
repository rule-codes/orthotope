#if (os(macOS) || os(Linux)) && !DEBUG
    import Affine
    import Benchmark
    import Boundary
    import Displacement
    import Foundation
    import Orthotope
    import Testing

    extension Allocations {
        @Test
        func `Orthotope counted by hand`() throws {
            let half = try Magnitude<Swift.Double>(validating: 1)
            let center = Point<2, Swift.Double>(x: 0, y: 0)
            let box = Orthotope<2, Swift.Double>(center: center, halfExtents: Size(repeating: half))
            let cube = Orthotope<2, Swift.Double>.Hypercube(center: center, halfSide: half)
            let point = Point<2, Swift.Double>(x: 0.5, y: 0.5)
            let displacement: (Point<2, Swift.Double>, Point<2, Swift.Double>) -> Vector<2, Swift.Double> = { a, b in
                b.coordinates - a.coordinates
            }
            Self.record("Orthotope.init(center:halfExtents:)", expected: 0) {
                Benchmark.consume(Orthotope<2, Swift.Double>(center: center, halfExtents: Size(repeating: half)))
            }
            Self.record("Orthotope.init(_:)", expected: 0) { Benchmark.consume(Orthotope<2, Swift.Double>(cube)) }
            Self.record("Orthotope.contains(_:using:)", expected: 0) {
                Benchmark.consume(box.contains(point, using: displacement))
            }
            Self.record("Orthotope.contains(interior:using:)", expected: 0) {
                Benchmark.consume(box.contains(interior: point, using: displacement))
            }
            Self.record("Orthotope.Hypercube.init(center:halfSide:)", expected: 0) {
                Benchmark.consume(Orthotope<2, Swift.Double>.Hypercube(center: center, halfSide: half))
            }
            Self.record("Orthotope.Hypercube.init(_:)", expected: 0) {
                Benchmark.consume(Orthotope<2, Swift.Double>.Hypercube(box))
            }
            Self.record("Orthotope.Hypercube.orthotope", expected: 0) { Benchmark.consume(cube.orthotope) }
            let affine = Point<2, Swift.Double>.cartesian
            Self.record("Orthotope.corner(_:using:)", expected: 0) {
                Benchmark.consume(box.corner(.topLeft, using: affine))
            }
            let encoder = JSONEncoder()
            let decoder = JSONDecoder()
            let boxData = try encoder.encode(box)
            let cubeData = try encoder.encode(cube)
            Self.record("Orthotope.encode(to:)", expected: 22) {
                do { Benchmark.consume(try encoder.encode(box)) } catch {}
            }
            Self.record("Orthotope.init(from:)", expected: 25) {
                do { Benchmark.consume(try decoder.decode(Orthotope<2, Swift.Double>.self, from: boxData)) } catch {}
            }
            Self.record("Orthotope.Hypercube.encode(to:)", expected: 17) {
                do { Benchmark.consume(try encoder.encode(cube)) } catch {}
            }
            Self.record("Orthotope.Hypercube.init(from:)", expected: 19) {
                do {
                    Benchmark.consume(try decoder.decode(Orthotope<2, Swift.Double>.Hypercube.self, from: cubeData))
                } catch {}
            }
        }
    }
#endif
