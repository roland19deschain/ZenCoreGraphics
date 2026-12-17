import CoreGraphics

public extension CGRect {
	
	/// Creates a rectangle with the given center and size.
	///
	/// - Parameters:
	///   - center: The center of the rectangle.
	///   - size: The size of the rectangle.
	init(
		center: CGPoint,
		size: CGSize
	) {
		self.init(
			x: center.x - size.width / 2,
			y: center.y - size.height / 2,
			width: size.width,
			height: size.height
		)
	}
	
	/// Creates a rectangle with the given size and the zero origin.
	///
	/// - Parameter size: The size of the rectangle.
	init(size: CGSize) {
		self.init(
			origin: .zero,
			size: size
		)
	}
	
}
