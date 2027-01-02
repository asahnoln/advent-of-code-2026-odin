package day2_test

import "core:testing"
import "src:day2"

@(test)
travel_length :: proc(t: ^testing.T) {
	tests := []struct {
		p:    string,
		want: int,
	} {
		{"o", 1}, //
		{"oy", 2},
		{"r", 6},
		{"rrr", 18},
		{"obbvb", 16},
		{"roygbv", 11},
		{"vbgyor", 30},
		{"vvvvvv", 35},
	}

	for tt in tests {
		got := day2.travel_length(transmute([]byte)tt.p)
		testing.expectf(t, got == tt.want, "for program %q: got %v; want %v", tt.p, got, tt.want)
	}
}

@(test)
input :: proc(t: ^testing.T) {
	p := #load("../../inputs/day2-input.txt")

	got := day2.travel_length(p[:len(p) - 1])

	testing.expect_value(t, got, 3529)
}
