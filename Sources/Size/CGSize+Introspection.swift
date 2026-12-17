import CoreGraphics

public extension CGSize {
	
	/// Returns the ratio of the width to the height, or `0` if the height is `0`.
	var aspectRatio: CGFloat {
		height == 0 ? 0 : width / height
	}
	
	/// Returns the width or the height, whichever is bigger.
	var maxDimension: CGFloat {
		max(width, height)
	}
	
	/// Returns the width or the height, whichever is smaller.
	var minDimension: CGFloat {
		min(width, height)
	}
	
}
