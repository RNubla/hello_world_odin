package triangle

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

get_user_number :: proc(prompt: string) -> f64 {
	// 1. Create a dynamic buffer to hold the typed characters temporarily
	buffer: [128]u8

	fmt.print(prompt)

	// read char from standard console inputs stream
	bytes_read, err := os.read(os.stdin, buffer[:])
	if (err != nil) {
		fmt.println("Error reading keyboard input")
		return 0.0
	}

	// convert the byte buffer into odin string
	input_text := string(buffer[:bytes_read])

	// 4. Strip invisible trailing characters (like the Enter/Return key newline)
	clean_text := strings.trim_space(input_text)

	// 5. Parse the text string ("3.14") into a real float number (3.14)
	value, success := strconv.parse_f64(clean_text)

	if !success {
		fmt.println("⚠️ Invalid input! Defaulting to 0.0")
		return 0.0
	}

	return value
}
