package triangle

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

get_raw_input :: proc(prompt: string) -> string {
	buffer: [128]u8

	fmt.print(prompt)

	// read char from standard console inputs stream
	bytes_read, err := os.read(os.stdin, buffer[:])
	if err != nil do return ""
	return strings.clone(strings.trim_space(string(buffer[:bytes_read])))
}

get_valid_number :: proc(prompt: string) -> f64 {
	for {
		input := get_raw_input(prompt)
		val, ok := strconv.parse_f64(input)
		if ok && val > 0 {
			return val
		}
		fmt.printf("⚠️ Invalid input! Please Enter Positive numbers")
	}
}
