package triangle

import "core:fmt"

main :: proc() {
	fmt.printf("Hello Odin")

	triangle: Triangle

	triangle.sideA = get_user_number("Enter length for Side A: ")
	triangle.sideB = get_user_number("Enter length for Side B: ")

	// guard against 0.0 inputs or negative math logic
	if triangle.sideA <= 0 || triangle.sideB <= 0 {
		fmt.println("🚨 Sides must be greater than 0.0")
		return
	}

	fmt.printf("Side A: %.2f\n", triangle.sideA)
	fmt.printf("Side B: %.2f\n", triangle.sideB)

	calculate_hypotenuse(&triangle)
	fmt.printf("Side C: %.2f\n", triangle.sideC)

}
