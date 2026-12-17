import CoreGraphics

public extension CGVector {
	
	/// Creates a vector from the origin to the given point.
	///
	/// - Parameter point: The end point of the vector.
	init(point: CGPoint) {
		self.init(
			dx: point.x,
			dy: point.y
		)
	}
	
	/// Creates a vector from one point to another.
	///
	/// - Parameters:
	///   - from: The start point of the vector.
	///   - to: The end point of the vector.
	init(
		from: CGPoint,
		to: CGPoint
	) {
		self.init(
			dx: to.x - from.x,
			dy: to.y - from.y
		)
	}
	
	/// Creates a vector of length `1.0` with the given angle.
	///
	/// - Parameter angle: The angle of the vector, in radians. An angle of `0` points to the right.
	init(angle: CGFloat) {
		self.init(
			dx: cos(angle),
			dy: sin(angle)
		)
	}
	
}
