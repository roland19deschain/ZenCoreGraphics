import CoreGraphics

// MARK: - Addition

/// Adds two vectors and returns their sum.
///
/// - Parameters:
///   - left: The first vector to add.
///   - right: The second vector to add.
public func +(left: CGVector, right: CGVector) -> CGVector {
	CGVector(
		dx: left.dx + right.dx,
		dy: left.dy + right.dy
	)
}

/// Adds a vector to another and stores the result in the left-hand-side variable.
///
/// - Parameters:
///   - left: The vector to change.
///   - right: The vector to add.
public func +=(left: inout CGVector, right: CGVector) {
	left = left + right
}

// MARK: - Subtraction

/// Subtracts one vector from another and returns their difference.
///
/// - Parameters:
///   - left: The vector to subtract from.
///   - right: The vector to subtract.
public func -(left: CGVector, right: CGVector) -> CGVector {
	CGVector(
		dx: left.dx - right.dx,
		dy: left.dy - right.dy
	)
}

/// Subtracts a vector from another and stores the result in the left-hand-side variable.
///
/// - Parameters:
///   - left: The vector to change.
///   - right: The vector to subtract.
public func -=(left: inout CGVector, right: CGVector) {
	left = left - right
}

// MARK: - Multiplication

/// Multiplies two vectors component-wise and returns their product.
///
/// - Parameters:
///   - left: The first vector to multiply.
///   - right: The second vector to multiply.
public func *(left: CGVector, right: CGVector) -> CGVector {
	CGVector(
		dx: left.dx * right.dx,
		dy: left.dy * right.dy
	)
}

/// Multiplies a vector by another component-wise and stores the result in the left-hand-side variable.
///
/// - Parameters:
///   - left: The vector to change.
///   - right: The vector to multiply by.
public func *=(left: inout CGVector, right: CGVector) {
	left = left * right
}

/// Multiplies both components of the vector by the scalar value and returns the result.
///
/// - Parameters:
///   - vector: The vector to multiply.
///   - scalar: The value to multiply both components by.
public func *(vector: CGVector, scalar: CGFloat) -> CGVector {
	CGVector(
		dx: vector.dx * scalar,
		dy: vector.dy * scalar
	)
}

/// Multiplies both components of the vector by the scalar value and stores the result in the left-hand-side variable.
///
/// - Parameters:
///   - vector: The vector to change.
///   - scalar: The value to multiply both components by.
public func *=(vector: inout CGVector, scalar: CGFloat) {
	vector = vector * scalar
}

// MARK: - Division

/// Divides one vector by another component-wise and returns their quotient.
///
/// - Parameters:
///   - left: The vector to divide.
///   - right: The vector to divide by.
public func /(left: CGVector, right: CGVector) -> CGVector {
	CGVector(
		dx: left.dx / right.dx,
		dy: left.dy / right.dy
	)
}

/// Divides a vector by another component-wise and stores the result in the left-hand-side variable.
///
/// - Parameters:
///   - left: The vector to change.
///   - right: The vector to divide by.
public func /=(left: inout CGVector, right: CGVector) {
	left = left / right
}

/// Divides both components of the vector by the scalar value and returns the result.
///
/// - Parameters:
///   - vector: The vector to divide.
///   - scalar: The value to divide both components by.
public func /(vector: CGVector, scalar: CGFloat) -> CGVector {
	CGVector(
		dx: vector.dx / scalar,
		dy: vector.dy / scalar
	)
}

/// Divides both components of the vector by the scalar value and stores the result in the left-hand-side variable.
///
/// - Parameters:
///   - vector: The vector to change.
///   - scalar: The value to divide both components by.
public func /=(vector: inout CGVector, scalar: CGFloat) {
	vector = vector / scalar
}

// MARK: - Linear Interpolation

/// Returns a vector linearly interpolated between two vectors.
///
/// ```swift
/// lerp(start: CGVector(dx: 0, dy: 0), end: CGVector(dx: 10, dy: 20), t: 0.5) // (5, 10)
/// ```
///
/// - Parameters:
///   - start: The vector at `t == 0`.
///   - end: The vector at `t == 1`.
///   - t: The interpolation progress, usually from `0.0` to `1.0`.
public func lerp(start: CGVector, end: CGVector, t: CGFloat) -> CGVector {
	start + (end - start) * t
}
