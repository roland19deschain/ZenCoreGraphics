import CoreGraphics

public extension CGPoint {
	
	/// Returns the angle of the line from the receiver to the given point, in radians.
	///
	/// The angle is in the `-π...π` range, an angle of `0` points to the right.
	///
	/// - Parameter end: The end point of the line.
	/// - Returns: The angle, in radians.
	func angle(to end: CGPoint) -> CGFloat {
		atan2(end.y - y, end.x - x)
	}
	
	/// Returns the distance between the receiver and the given point.
	///
	/// ```swift
	/// CGPoint(x: 0, y: 0).distance(to: CGPoint(x: 3, y: 4)) // 5
	/// ```
	///
	/// - Parameter point: The point to measure the distance to.
	/// - Returns: The distance between the points.
	func distance(to point: CGPoint) -> CGFloat {
		sqrt(pow(x - point.x, 2) + pow(y - point.y, 2))
	}
	
	/// Returns a Boolean value indicating whether the receiver is equal
	/// to the given point within the specified accuracy.
	///
	/// - Parameters:
	///   - point: The point to compare with.
	///   - accuracy: The maximum difference of `x` and `y` for the points to be considered equal.
	/// - Returns: `true` if both `x` and `y` differ by less than `accuracy`, otherwise `false`.
	func isEqual(
		to point: CGPoint,
		accuracy: CGFloat
	) -> Bool {
		abs(x - point.x) < accuracy
		&& abs(y - point.y) < accuracy
	}
	
}
