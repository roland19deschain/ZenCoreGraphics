import CoreGraphics

public extension CGVector {
	
	/// Adds the given offsets to the components of the vector.
	///
	/// - Parameters:
	///   - dx: The value to add to the horizontal component.
	///   - dy: The value to add to the vertical component.
	mutating func offset(
		dx: CGFloat,
		dy: CGFloat
	) {
		self.dx += dx
		self.dy += dy
	}
	
	/// Normalizes the vector to the length of `1.0`, keeping its direction.
	mutating func normalize() {
		self = normalized
	}
	
}
