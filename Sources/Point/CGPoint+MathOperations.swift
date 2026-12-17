import CoreGraphics

// MARK: - Addition

/// Adds two points and produces a point which is their sum.
///
/// - Parameters:
///   - lhs: The first point to add.
///   - rhs: The second point to add.
public func +(lhs: CGPoint, rhs: CGPoint) -> CGPoint {
	CGPoint(
		x: lhs.x + rhs.x,
		y: lhs.y + rhs.y
	)
}

/// Adds two points, produces a point which is their sum and stores the result in the left-hand-side variable.
///
/// - Parameters:
///   - lhs: The first point to add.
///   - rhs: The second point to add.
public func +=(lhs: inout CGPoint, rhs: CGPoint) {
	lhs = lhs + rhs
}

/// Adds the value to both `x` and `y` of the point and produces a new point.
///
/// - Parameters:
///   - lhs: The point.
///   - rhs: The value to add to `lhs`.
public func +(lhs: CGPoint, rhs: CGFloat) -> CGPoint {
	CGPoint(
		x: lhs.x + rhs,
		y: lhs.y + rhs
	)
}

/// Adds the value to both `x` and `y` of the point and stores the result in the left-hand-side variable.
///
/// - Parameters:
///   - lhs: The point to change.
///   - rhs: The value to add.
public func +=(lhs: inout CGPoint, rhs: CGFloat) {
	lhs = lhs + rhs
}

// MARK: - Subtraction

/// Subtracts one point from another and produces a point that is their difference.
///
/// - Parameters:
///   - lhs: The point.
///   - rhs: The point to subtract from `lhs`.
public func -(lhs: CGPoint, rhs: CGPoint) -> CGPoint {
	CGPoint(
		x: lhs.x - rhs.x,
		y: lhs.y - rhs.y
	)
}

/// Subtracts one point from another and stores the difference in the left-hand-side variable.
///
/// - Parameters:
///   - lhs: The point.
///   - rhs: The point to subtract from `lhs`.
public func -=(lhs: inout CGPoint, rhs: CGPoint) {
	lhs = lhs - rhs
}

/// Subtracts the value from both `x` and `y` of the point and produces a new point.
///
/// - Parameters:
///   - lhs: The point.
///   - rhs: The value to subtract from `lhs`.
public func -(lhs: CGPoint, rhs: CGFloat) -> CGPoint {
	CGPoint(
		x: lhs.x - rhs,
		y: lhs.y - rhs
	)
}

/// Subtracts the value from both `x` and `y` of the point and stores the result in the left-hand-side variable.
///
/// - Parameters:
///   - lhs: The point.
///   - rhs: The value to subtract from `lhs`.
public func -=(lhs: inout CGPoint, rhs: CGFloat) {
	lhs = lhs - rhs
}

// MARK: - Multiplication

/// Multiplies two points component-wise and produces a point which is their product.
///
/// - Parameters:
///   - lhs: The first point to multiply.
///   - rhs: The second point to multiply.
public func *(lhs: CGPoint, rhs: CGPoint) -> CGPoint {
	CGPoint(
		x: lhs.x * rhs.x,
		y: lhs.y * rhs.y
	)
}

/// Multiplies two points component-wise and stores the product in the left-hand-side variable.
///
/// - Parameters:
///   - lhs: The first point to multiply.
///   - rhs: The second point to multiply.
public func *=(lhs: inout CGPoint, rhs: CGPoint) {
	lhs = lhs * rhs
}

/// Multiplies both `x` and `y` of the point by the value and produces a new point.
///
/// - Parameters:
///   - lhs: The point.
///   - rhs: The value to multiply `lhs` by.
public func *(lhs: CGPoint, rhs: CGFloat) -> CGPoint {
	CGPoint(
		x: lhs.x * rhs,
		y: lhs.y * rhs
	)
}

/// Multiplies both `x` and `y` of the point by the value and stores the result in the left-hand-side variable.
///
/// - Parameters:
///   - lhs: The point.
///   - rhs: The value to multiply `lhs` by.
public func *=(lhs: inout CGPoint, rhs: CGFloat) {
	lhs = lhs * rhs
}

// MARK: - Division

/// Divides one point by another component-wise and produces a point which is their quotient.
///
/// - Parameters:
///   - lhs: The point to divide.
///   - rhs: The point to divide `lhs` by.
public func /(lhs: CGPoint, rhs: CGPoint) -> CGPoint {
	CGPoint(
		x: lhs.x / rhs.x,
		y: lhs.y / rhs.y
	)
}

/// Divides one point by another component-wise and stores the quotient in the left-hand-side variable.
///
/// - Parameters:
///   - lhs: The point to divide.
///   - rhs: The point to divide `lhs` by.
public func /=(lhs: inout CGPoint, rhs: CGPoint) {
	lhs = lhs / rhs
}

/// Divides both `x` and `y` of the point by the value and produces a new point.
///
/// - Parameters:
///   - lhs: The point.
///   - rhs: The value to divide `lhs` by.
public func /(lhs: CGPoint, rhs: CGFloat) -> CGPoint {
	CGPoint(
		x: lhs.x / rhs,
		y: lhs.y / rhs
	)
}

/// Divides both `x` and `y` of the point by the value and stores the result in the left-hand-side variable.
///
/// - Parameters:
///   - lhs: The point.
///   - rhs: The value to divide `lhs` by.
public func /=(lhs: inout CGPoint, rhs: CGFloat) {
	lhs = lhs / rhs
}
