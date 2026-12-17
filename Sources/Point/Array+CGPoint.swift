import CoreGraphics
import ZenSwift

public extension Array where Element == CGPoint {
	
	/// The direction in which a sequence of points goes around.
	enum CircularMotionDirection: Sendable {
		/// From the top to the right, then down and then to the left, and back up to the top.
		case clockwise
		/// The opposite sense of rotation or revolution is counterclockwise.
		case counterClockwise
		/// Collinearity of a set of points is the property of their lying on a single line.
		case collinear
	}
	
	/// Returns the direction in which the points go around, in a coordinate system
	/// with the y-axis pointing down (UIKit).
	///
	/// The points are treated as the vertices of a closed polygon.
	var circularMotionDirection: CircularMotionDirection {
		guard count > 1 else {
			return .collinear
		}
		// Shoelace formula: the sign of the doubled signed area of the polygon.
		// Neighbors are taken by index, so repeated points are handled correctly.
		var sum: CGFloat = 0
		
		for index in indices {
			let current = self[index]
			let next = self[(index + 1) % count]
			sum += (next.x - current.x) * (next.y + current.y)
		}
		
		switch sum {
		case let sum where sum < 0:
			return .clockwise
		case let sum where sum > 0:
			return .counterClockwise
		default:
			return .collinear
		}
	}
	
	/// Returns a Boolean value indicating whether the array contains the given point
	/// within the specified accuracy.
	///
	/// - Parameters:
	///   - point: The point to search for.
	///   - accuracy: The maximum difference of `x` and `y` for points to be considered equal.
	/// - Returns: `true` if the array contains a point equal to `point`, otherwise `false`.
	func contains(
		_ point: CGPoint,
		accuracy: CGFloat
	) -> Bool {
		for current in self {
			if current.isEqual(
				to: point,
				accuracy: accuracy
			) {
				return true
			}
		}
		return false
	}
	
	/// Returns the point of the array nearest to the given point.
	///
	/// - Parameter point: The point to measure the distance to.
	/// - Returns: The nearest point, or `nil` if the array is empty.
	func nearest(to point: CGPoint) -> Element? {
		guard count > 0 else {
			return nil
		}
		
		var smallestDistance: CGFloat = .infinity
		var nearestPoint: CGPoint = .zero
		
		for currentPoint in self {
			let currentDistance = currentPoint.distance(to: point)
			
			if currentDistance < smallestDistance {
				smallestDistance = currentDistance
				nearestPoint = currentPoint
			}
		}
		
		return nearestPoint
	}
	
}
