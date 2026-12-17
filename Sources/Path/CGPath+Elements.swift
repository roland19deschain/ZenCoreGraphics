import CoreGraphics

public extension CGPath {
	
	/// Returns the points of all path elements in the receiver, including control points.
	///
	/// Close subpath elements have no points and are skipped.
	var pathElementsPoints: [CGPoint] {
		var arrayPoints: [CGPoint] = []
		
		forEach { element in
			switch element.type {
			case .moveToPoint:
				arrayPoints.append(element.points[0])
			case .addLineToPoint:
				arrayPoints.append(element.points[0])
			case .addQuadCurveToPoint:
				arrayPoints.append(element.points[0])
				arrayPoints.append(element.points[1])
			case .addCurveToPoint:
				arrayPoints.append(element.points[0])
				arrayPoints.append(element.points[1])
				arrayPoints.append(element.points[2])
			default:
				break
			}
		}
		
		return arrayPoints
	}
	
	/// Returns the points of all path elements in the receiver, including control points,
	/// and the type of the element each point belongs to.
	///
	/// Both arrays have the same length. Close subpath elements are skipped.
	var pathElementsPointsAndTypes: ([CGPoint], [CGPathElementType]) {
		var arrayPoints: [CGPoint] = []
		var arrayTypes: [CGPathElementType] = []
		
		forEach { element in
			switch element.type {
			case .moveToPoint:
				arrayPoints.append(element.points[0])
				arrayTypes.append(element.type)
			case .addLineToPoint:
				arrayPoints.append(element.points[0])
				arrayTypes.append(element.type)
			case .addQuadCurveToPoint:
				arrayPoints.append(element.points[0])
				arrayPoints.append(element.points[1])
				arrayTypes.append(element.type)
				arrayTypes.append(element.type)
			case .addCurveToPoint:
				arrayPoints.append(element.points[0])
				arrayPoints.append(element.points[1])
				arrayPoints.append(element.points[2])
				arrayTypes.append(element.type)
				arrayTypes.append(element.type)
				arrayTypes.append(element.type)
			default:
				break
			}
		}
		
		return (arrayPoints, arrayTypes)
	}
	
	/// A closure that receives a path element.
	typealias Body = @convention(block) (CGPathElement) -> Void
	
	/// Calls the given closure on each element of the path, in order.
	///
	/// - Parameter body: The closure to call on each element of the path.
	func forEach(
		body: @escaping Body
	) {
		let callback: @convention(c) (
			UnsafeMutableRawPointer,
			UnsafePointer<CGPathElement>
		) -> Void = { info, element in
			let body = unsafeBitCast(info, to: Body.self)
			body(element.pointee)
		}
		
		apply(
			info: unsafeBitCast(body, to: UnsafeMutableRawPointer.self),
			function: unsafeBitCast(callback, to: CGPathApplierFunction.self)
		)
	}
	
}
