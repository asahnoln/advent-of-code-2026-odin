package day1_test

import "core:slice"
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
		{
			"two ids return the same ids",
			{1, 2},
			{1, 2}, //
		},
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
			{1, 1, 2, 2, 3, 3, 4},
			{1, 2, 3}, //
		},
		{
			"repeating ids return the most common ids",
			{1, 2, 1, 4, 3, 2, 3},
			{1, 2, 3}, //
		},
		{
			"repeating ids return the most common ids, with least common being in order met",
			{1, 1, 2, 2, 4, 3},
			{1, 2, 4}, //
		},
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
}
