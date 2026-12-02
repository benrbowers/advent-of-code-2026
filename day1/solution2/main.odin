package main

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

/*
The elves are trying to categorize items based on
their IDs. They know the three most common items
and therefore need to know what the three most common
IDs are.

Input is a list of those IDs.

Answer is the top 3 IDs multiplied together.

----- Part 2 -----
For part two, do the same the with the 3 LEAST 
often occurring IDs.
*/

input_path :: "./day1/input.txt"

main :: proc() {
	input, err := os.read_entire_file(input_path, context.allocator)
	if err != nil {
		fmt.eprintln("Failed to load file at:", input_path)
		fmt.eprintfln("ERROR: %w", err)
		return
	}
	defer delete(input)
	fmt.printfln("Successfully loaded file of size %d bytes.", len(input))

	ids := make(map[string]int)
	defer delete(ids)

	it := string(input)
	for line in strings.split_lines_iterator(&it) {
		exists := line in ids
		if exists {
			ids[line] += 1
		} else {
			ids[line] = 1
		}
	}

	bot := [3]string{"", "", ""}

	for key in ids {
		id := key // Make new var so I can reassign
		if bot[0] == "" || ids[id] < ids[bot[0]] {
			curr := bot[0]
			bot[0] = id
			if bot[0] == "" {
				continue
			}
			id = curr // Reassign so that current id "falls through"
		}
		if bot[1] == "" || ids[id] < ids[bot[1]] {
			curr := bot[1]
			bot[1] = id
			if bot[1] == "" {
				continue
			}
			id = curr
		}
		if bot[2] == "" || ids[id] < ids[bot[2]] {
			curr := bot[2]
			bot[2] = id
			if bot[2] == "" {
				continue
			}
		}
	}

	answer := 1

	for id in bot {
		value, valid := strconv.parse_int(id)
		if !valid {
			fmt.eprintf(`Failed to parse "%s" as int.`, id)
			return
		}

		answer *= value
	}

	fmt.println("Bottom:", bot)
	fmt.println("Final answer:", answer)
}
