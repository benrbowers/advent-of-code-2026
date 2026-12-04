#+feature dynamic-literals

package main

import "core:fmt"
import "core:os"

/*
The elves have a gardening robot that follows a
colored path that uses the pattern "roygbv" over
and over. The robot uses a program that consists of
a list of letters that tell it which color to go to
next. The robot always goes to the closest instance
of that color.

Input is a program of colors.

Answer is the distance traveled by a robot that uses
that program.
*/

INPUT_PATH :: "./day2/input.txt"

Path :: enum {
	r,
	o,
	y,
	g,
	b,
	v,
}

to_path := map[rune]Path {
	'r' = .r,
	'o' = .o,
	'y' = .y,
	'g' = .g,
	'b' = .b,
	'v' = .v,
}

main :: proc() {
	data, err := os.read_entire_file(INPUT_PATH, context.allocator)
	if err != nil {
		fmt.eprintln("Failed to load file from:", INPUT_PATH)
		fmt.eprintfln("ERROR: %w", err)
	}
	defer delete(data)
	fmt.printfln("Successfully loaded file of size %d bytes.", len(data))

	total_distance := 0
	current_color := Path.r

	input := string(data)
	for color in input {
		if color == '\n' {
			continue
		}

		path, valid := to_path[color]
		if !valid {
			fmt.eprintfln("Invalid color in input: %w.", color)
			return
		}

		total_distance += calc_steps(current_color, path)
		current_color = path
	}

	fmt.println("Total distance traveled:", total_distance)
}

calc_steps :: proc(start, stop: Path) -> int {
	if stop > start {
		return int(stop - start)
	} else if stop < start {
		return len(Path) - int(start) + int(stop)
	} else {
		return len(Path)
	}
}
