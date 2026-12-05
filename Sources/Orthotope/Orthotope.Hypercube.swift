public import Point
import Size

extension Orthotope {
    /// An orthotope whose half extents are equal on every axis: a center and one half side.
    public struct Hypercube {
        public var center: Point<N, Scalar>
        public var halfSide: Magnitude<Scalar>

        public init(center: Point<N, Scalar>, halfSide: Magnitude<Scalar>) {
            self.center = center
            self.halfSide = halfSide
        }
    }
}

extension Orthotope.Hypercube {
    public var orthotope: Orthotope<N, Scalar> {
        Orthotope(self)
    }
}

extension Orthotope.Hypercube: Equatable {}
extension Orthotope.Hypercube: Hashable where Scalar: Hashable {}
extension Orthotope.Hypercube: Sendable where Scalar: Sendable {}

#if !hasFeature(Embedded)
    extension Orthotope.Hypercube {
        private enum CodingKeys: String, CodingKey { case center, halfSide }
    }

    extension Orthotope.Hypercube: Encodable where Scalar: Encodable {
        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(center.coordinates, forKey: .center)
            try container.encode(halfSide, forKey: .halfSide)
        }
    }

    extension Orthotope.Hypercube: Decodable where Scalar: Decodable {
        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.init(
                center: Point(coordinates: try container.decode(Vector<N, Scalar>.self, forKey: .center)),
                halfSide: try container.decode(Magnitude<Scalar>.self, forKey: .halfSide)
            )
        }
    }
#endif

extension Orthotope.Hypercube {

    public init?(_ orthotope: Orthotope<N, Scalar>) {
        let side: Magnitude<Scalar>
        if N == 0 {
            side = .zero
        } else {
            side = orthotope.halfExtents[0]
            guard (1..<N).allSatisfy({ orthotope.halfExtents[Ordinal(UInt($0))] == side }) else { return nil }
        }
        self.init(center: orthotope.center, halfSide: side)
    }
}

@available(*, deprecated, message: "rewrite: Orthotope<$0, $1>.Hypercube")
public typealias Hypercube<let N: Int, Scalar: Magnitude.Scalar> = Orthotope<N, Scalar>.Hypercube
