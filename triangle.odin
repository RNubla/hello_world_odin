package triangle
import "core:fmt"
import "core:math"
Triangle :: struct {
	sideA: f64,
	sideB: f64,
	sideC: f64,
}


calculate_hypotenuse :: proc() {
	fmt.println("\n--- Calculate Hypotenuse ---")
	a := get_valid_number("Enter Side A: ")
	b := get_valid_number("Enter Side B: ")

	c := math.sqrt_f64((a * a) + (b * b))
	fmt.printf("✅ The Hypotenuse is: %.4f\n\n", c)}
