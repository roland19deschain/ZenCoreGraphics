import CoreGraphics

public extension CGRect {
	
	/// The center point of the rectangle. Setting it moves the rectangle, keeping its size.
	var center: CGPoint {
		get {
			CGPoint(
				x: midX,
				y: midY)
			
		}
		
		set {
			origin = CGPoint(
				x: newValue.x - width / 2,
				y: newValue.y - height / 2
			)
		}
	}
	
	/// Returns the rectangle with the same size and the zero origin.
	var zeroed: CGRect {
		CGRect(
			origin: .zero,
			size: size
		)
	}
	
}
