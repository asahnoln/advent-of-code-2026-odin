package day2_test

import "core:log"
import "core:slice"
import "core:strings"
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
cmp :: proc(t: ^testing.T) {
	tests := []struct {
		i, j: byte,
		want: slice.Ordering,
	} {
		{'r', 'r', .Equal}, //
		{'r', 'v', .Greater}, //
		{'v', 'b', .Greater}, //
		{'b', 'g', .Greater}, //
		{'g', 'y', .Greater}, //
		{'y', 'o', .Greater}, //
		{'o', 'y', .Less}, //
		{'y', 'g', .Less}, //
		{'g', 'b', .Less}, //
		{'b', 'v', .Less}, //
		{'v', 'r', .Less}, //
	}

	for tt in tests {
		got := day2.cmp(tt.i, tt.j)
		testing.expectf(
			t,
			got == tt.want,
			"for %q and %q: got %v; want %v",
			tt.i,
			tt.j,
			got,
			tt.want,
		)
	}

}

@(test)
prog_sort :: proc(t: ^testing.T) {
	tests := []struct {
		p:    string,
		want: string,
	} {
		{"vrvbvg", "rvvvbg"}, //
		{"rybryb", "rrbbyy"},
	}

	for tt in tests {
		got := strings.clone(tt.p)
		defer delete(got)

		slice.reverse_sort_by_cmp(transmute([]byte)got, day2.cmp)
		testing.expectf(t, got == tt.want, "for program %q: got %v; want %v", tt.p, got, tt.want)
	}
}

@(test)
input :: proc(t: ^testing.T) {
	p := #load("../../inputs/day2-input.txt")

	got := day2.travel_length(p[:len(p) - 1])

	testing.expect_value(t, got, 3529)
}


@(test)
input_ordered :: proc(t: ^testing.T) {
	inp := #load("../../inputs/day2-input.txt", string)

	p := strings.clone(inp[:len(inp) - 1])
	defer delete(p)
	slice.reverse_sort_by_cmp(transmute([]byte)p, day2.cmp)

	got := day2.travel_length(transmute([]byte)p)

	testing.expect_value(t, got, 5815)
}
