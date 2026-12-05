package main

import "core:fmt"
import "core:os"
import "core:strings"

/*
The elves have arrived at a forest searching for
petrichor. They need to know if the forest is
artificial or not. Artificial forests have trees
planted in perfect squares. So, the elves need to
know how many groups of 4 trees are planted in
perfect squares in the area.

Input is a map of empty plots (.) and trees (#).

Answer is the number of perfect squares.
*/

INPUT_PATH :: "./day3/input.txt"

main :: proc() {
	data, err := os.read_entire_file(INPUT_PATH, context.allocator)
	if err != nil {
		fmt.eprintln("Failed to load file from:", INPUT_PATH)
		fmt.eprintfln("ERROR: %w", err)
		return
	}
	defer delete(data)
	fmt.printfln("Successfully loaded file of size %d bytes.", len(data))

	trees := make([dynamic][dynamic]bool)
	defer delete(trees)

	input := string(data)
	for row in strings.split_lines_iterator(&input) {
		append(&trees, [dynamic]bool{})
		for tile in row {
			append(&trees[len(trees) - 1], tile == '#')
		}
	}

	height := len(trees)
	width := len(trees[0])
	max_size := max(height, width)
	square_count := 0

	for size in 2 ..= max_size {
		for x in 0 ..= width - size {
			for y in 0 ..= height - size {
				corner_1 := trees[x][y]
				corner_2 := trees[x + size - 1][y]
				corner_3 := trees[x][y + size - 1]
				corner_4 := trees[x + size - 1][y + size - 1]
				if corner_1 && corner_2 && corner_3 && corner_4 {
					square_count += 1
				}
			}
		}
	}

	fmt.println("Number of perfect squares:", square_count)
}
