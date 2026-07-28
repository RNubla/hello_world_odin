package triangle
import "core:fmt"
import "core:math"
Triangle :: struct {
	sideA: f64,
	sideB: f64,
	sideC: f64,
}

calculate_missing_angle :: proc(t: Triangle) {
	fmt.println("\n--- Calculate Missing Angle ---")

	// Check if we have the minimum required data saved from option 1
	if t.sideA == 0 || t.sideC == 0 {
		fmt.println(
			"❌ Error: You must calculate the Hypotenuse (Option 1) first to populate Side A and Side C!",
		)
		return
	}

	if t.sideA >= t.sideC {
		fmt.println("❌ Error: Saved Side A must be shorter than Hypotenuse Side C.")
		return
	}

	angle_radians := math.asin(t.sideA / t.sideC)
	angle_degrees := angle_radians * math.DEG_PER_RAD

	fmt.printf("Using saved data (Side A: %.2f, Side C: %.2f):\n", t.sideA, t.sideC)
	fmt.printf(
		"✅ The missing angle is: %.2f° (and the other is %.2f°)\n",
		angle_degrees,
		90.0 - angle_degrees,
	)
}


calculate_hypotenuse :: proc(triangle: ^Triangle) {
	fmt.println("\n--- Calculate Hypotenuse ---")
	a := get_valid_number("Enter Side A: ")
	b := get_valid_number("Enter Side B: ")

	c := math.sqrt_f64((a * a) + (b * b))
	triangle.sideA = a
	triangle.sideB = b
	triangle.sideC = c
	fmt.printf("✅ The Hypotenuse is: %.4f\n\n", triangle.sideC)}
