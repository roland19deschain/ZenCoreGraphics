import CoreGraphics

public extension CGRect {
	
	/// The `origin.x` of the rectangle.
	var x: CGFloat {
		get { origin.x }
		set { origin.x = newValue }
	}
	
	/// The `origin.y` of the rectangle.
	var y: CGFloat {
		get { origin.y }
		set { origin.y = newValue }
	}
	
	/// The `size.width` of the rectangle.
	///
	/// Unlike the standard `width`, the value is not standardized, so it can be negative.
	var width: CGFloat {
		get { size.width }
		set { size.width = newValue }
	}
	
	/// The `size.height` of the rectangle.
	///
	/// Unlike the standard `height`, the value is not standardized, so it can be negative.
	var height: CGFloat {
		get { size.height }
		set { size.height = newValue }
	}
	
}
