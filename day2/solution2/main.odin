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

----- Part 2 -----
The robot does not travel nearly as far as the elves
need. Rearrange the input such that the color that
results in the farthest distance is always used.

Answer is the distance traveled using the new program.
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

	color_count := map[Path]int {
		.r = 0,
		.o = 0,
		.y = 0,
		.g = 0,
		.b = 0,
		.v = 0,
	}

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

		color_count[path] += 1
	}

	current_color := Path.r
	total_distance := 0

	for _ in 0 ..< len(input) - 1 {
		for i in 0 ..< len(Path) {
			max_color := rotate_back(current_color, i)
			if color_count[max_color] == 0 {
				continue
			}

			color_count[max_color] -= 1
			total_distance += calc_steps(current_color, max_color)
			current_color = max_color
			break
		}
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

rotate_back :: proc(path: Path, steps: int) -> Path {
	s := steps % len(Path)

	if int(path) + 1 > s {
		return path - Path(s)
	} else {
		return path + Path(len(Path) - s)
	}
}
