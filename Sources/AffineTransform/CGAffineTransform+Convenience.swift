import CoreGraphics

public extension CGAffineTransform {
	
	/// Returns an affine transformation matrix with the minimum non-zero scale (`0.0001`)
	/// along the x-axis and y-axis.
	///
	/// Use it as the starting or final transform of a scale animation,
	/// since animations cannot start from or end with a zero scale.
	static var smallestScaleXAndY: Self {
		CGAffineTransform(
			scaleX: 0.000_1,
			y: 0.000_1
		)
	}
	
}

