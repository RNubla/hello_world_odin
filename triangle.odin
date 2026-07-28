package triangle
import "core:fmt"
import "core:math"
Triangle :: struct {
	sideA: f64,
	sideB: f64,
	sideC: f64,
}


calculate_hypotenuse :: proc(triangle: ^Triangle) {
	triangle.sideC = math.sqrt_f64(
		(triangle.sideA * triangle.sideA) + (triangle.sideB * triangle.sideB),
	)
}
