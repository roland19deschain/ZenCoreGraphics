import CoreGraphics

public extension CGVector {
	
	/// Returns the length (magnitude) of the vector.
	var length: CGFloat {
		sqrt(dx * dx + dy * dy)
	}
	
	/// Returns the squared length of the vector. Cheaper than `length` for comparisons.
	var lengthSquared: CGFloat {
		dx * dx + dy * dy
	}
	
	/// Returns the angle of the vector, in radians.
	///
	/// The angle is in the `-π...π` range, an angle of `0` points to the right.
	var angle: CGFloat {
		atan2(dy, dx)
	}
	
	/// Returns the vector with the same direction and the length of `1.0`, or `.zero` for a zero vector.
	var normalized: CGVector {
		let len = length
		return len > 0 ? self / len : .zero
	}
	
	/// Returns the vector pointing in the opposite direction.
	var reverse: CGVector {
		CGVector(dx: -dx, dy: -dy)
	}
	
	/// Returns the vector with the reversed horizontal component.
	var horizontalReverse: CGVector {
		CGVector(dx: -dx, dy: dy)
	}
	
	/// Returns the vector with the reversed vertical component.
	var verticalReverse: CGVector {
		CGVector(dx: dx, dy: -dy)
	}
	
	/// Returns the dot product of the receiver and the given vector.
	///
	/// - Parameter vector: The second vector.
	/// - Returns: The dot product.
	func dotProduct(_ vector: CGVector) -> CGFloat {
		dx * vector.dx + dy * vector.dy
	}
	
	/// Returns the distance between the ends of the receiver and the given vector.
	///
	/// - Parameter vector: The second vector.
	/// - Returns: The length of the difference of the vectors.
	func distance(to vector: CGVector) -> CGFloat {
		(self - vector).length
	}
	
	/// Returns the angle between the receiver and the given vector, in radians.
	///
	/// - Parameter vector: The second vector.
	/// - Returns: The angle in the `0...π` range, or `0` if one of the vectors is a zero vector.
	func angle(to vector: CGVector) -> CGFloat {
		let dot = dotProduct(vector)
		let magnitude = length * vector.length
		
		guard magnitude != 0 else {
			return 0
		}
		
		var tmp = dot / magnitude
		
		if (tmp > 1) {
			tmp = 1
		} else if (tmp < -1) {
			tmp = -1
		}
		
		return acos(tmp)
	}
	
	/// Returns a Boolean value indicating whether the receiver is perpendicular to the given vector.
	///
	/// - Parameter vector: The second vector.
	/// - Returns: `true` if the dot product of the vectors is exactly `0`, otherwise `false`.
	func isPerpendicular(to vector: CGVector) -> Bool {
		dotProduct(vector) == 0
	}
	
}
