import CoreGraphics

public extension CGRect {
	
	/// Returns the area of the rectangle.
	var area: CGFloat {
		width * height
	}
	
	/// Returns the length of the rectangle's diagonal.
	var diagonalExtent: CGFloat {
		hypot(width, height)
	}
	
	/// Returns a rectangle made by cutting off the intersection with the given rectangle
	/// from the specified edge of the receiver.
	///
	/// - Parameters:
	///   - subtrahend: The rectangle to subtract from the receiver.
	///   - edge: The edge of the receiver to cut the intersection off from.
	/// - Returns: The remaining rectangle, or the receiver if the rectangles do not intersect.
	func subtract(
		_ subtrahend: CGRect,
		edge: CGRectEdge
	) -> CGRect {
		guard intersects(subtrahend) else {
			return self
		}
		let intersectSize: CGSize = intersection(subtrahend).size
		
		let distance: CGFloat = (edge == .minXEdge || edge == .maxXEdge)
		? intersectSize.width
		: intersectSize.height
		
		return divided(atDistance: distance, from: edge).remainder
	}
	
}
