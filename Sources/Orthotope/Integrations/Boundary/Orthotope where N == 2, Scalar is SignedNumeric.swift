#if Boundary
    public import Affine
    public import Boundary
    public import Displacement
    public import Point

    extension Orthotope where N == 2, Scalar: SignedNumeric {

        public func corner<Failure: Swift::Error>(
            _ corner: Boundary.Corner,
            using affine: Affine<Point<2, Scalar>, Displacement<2, Scalar>, Failure>
        ) throws(Failure) -> Point<2, Scalar> {
            let x = halfExtents.width.value
            let y = halfExtents.height.value
            let offset = Displacement(dx: corner.isLeft ? -x : x, dy: corner.isTop ? y : -y)
            return try affine.translated(center, by: offset)
        }
    }
#endif
