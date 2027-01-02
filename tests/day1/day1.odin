package day1_test

import "core:math"
import "core:slice"
import "core:strconv"
import "core:strings"
import "core:testing"
import "src:day1"

@(test)
find_3_most_commond_IDs :: proc(t: ^testing.T) {
	tests := []struct {
		name: string,
		ids:  []int,
		want: []int,
	} {
		{
			"nil returns nil",
			nil,
			nil, //
		},
		{
			"one id returns the same id",
			{1},
			{1}, //
		},
		// NOTE: Problematic as map doesn't guarantee order
		// {
		// 	"two ids return the same ids",
		// 	{1, 2},
		// 	{1, 2}, //
		// },
		{
			"repeating ids return the unique ids",
			{1, 1, 2},
			{1, 2}, //
		},
		{
			"repeating non-sequent ids return the unique ids",
			{1, 2, 1},
			{1, 2}, //
		},
		{
			"repeating ids return the most common ids",
			{1, 1, 1, 1, 2, 2, 2, 3, 3, 4},
			{1, 2, 3}, //
		},
		{
			"repeating ids return the most common ids",
			{1, 2, 1, 4, 3, 1, 2, 1, 2, 3},
			{1, 2, 3}, //
		},
		// NOTE: Probably they don't have such a case...
		// {
		// 	"repeating ids return the most common ids, with least common being in order met",
		// 	{1, 1, 1, 2, 2, 4, 3},
		// 	{1, 2, 4}, //
		// },
	}

	for tt in tests {
		got := day1.find_3_most_commond_IDs(tt.ids)
		defer delete(got)

		testing.expectf(t, slice.equal(got, tt.want), "%s: got %v; want %v", tt.name, got, tt.want)
	}
}

@(test)
example_find_3_most_commond_IDs :: proc(t: ^testing.T) {
	ids := []int {
		57,
		57,
		55,
		57,
		76,
		78,
		57,
		45,
		43,
		78,
		43,
		76,
		43,
		78,
		57,
		45,
		57,
		76,
		43,
		43,
		76,
	}


	got := day1.find_3_most_commond_IDs(ids)
	defer delete(got)

	want := []int{57, 43, 76}
	testing.expectf(t, slice.equal(got, want), "got %v; want %v", got, want)
}

@(test)
example_find_3_least_commond_IDs :: proc(t: ^testing.T) {
	ids := []int {
		57,
		57,
		55,
		57,
		76,
		78,
		57,
		45,
		43,
		78,
		43,
		76,
		43,
		78,
		57,
		45,
		57,
		76,
		43,
		43,
		76,
	}


	got := day1.find_3_least_commond_IDs(ids)
	defer delete(got)

	want := []int{55, 45, 78}
	testing.expectf(t, slice.equal(got, want), "got %v; want %v", got, want)
}

@(test)
convert_ids :: proc(t: ^testing.T) {
	got := day1.convert_ids(`1
2
3
`)
	defer delete(got)

	want := []int{1, 2, 3}
	testing.expectf(t, slice.equal(got, want), "got %v; want %v", got, want)
}

@(test)
input :: proc(t: ^testing.T) {
	ids := day1.convert_ids(#load("../../inputs/day1-input.txt", string))
	defer delete(ids)

	got := day1.find_3_most_commond_IDs(ids)
	defer delete(got)

	mul := math.prod(got)
	testing.expect_value(t, mul, 136963232)
}

@(test)
input_least :: proc(t: ^testing.T) {
	inp := #load("../../inputs/day1-input.txt", string)
	ls := strings.split_lines(inp)
	defer delete(ls)

	ids := make([]int, len(ls) - 1)
	defer delete(ids)

	for l, i in ls {
		if l == "" do continue
		ids[i], _ = strconv.parse_int(l)
	}

	got := day1.find_3_least_commond_IDs(ids)
	defer delete(got)

	mul := math.prod(got)
	testing.expect_value(t, mul, 482478000)
}
