package day2

import "core:slice"

travel_length :: proc(p: []byte) -> (l: int) {
	ptrn := "roygbv"

	for pc in p {
		c: byte
		for pc != c {
			l += 1
			c = ptrn[l % len(ptrn)]
		}
	}

	return l
}

cmp :: proc(i, j: byte) -> slice.Ordering {
	x := char_to_power(i)
	y := char_to_power(j)

	switch {
	case x < y:
		return .Less
	case x > y:
		return .Greater
	}

	return .Equal
}

char_to_power :: proc(c: byte) -> (p: int) {
	switch c {
	case 'r':
		p = 6
	case 'v':
		p = 5
	case 'b':
		p = 4
	case 'g':
		p = 3
	case 'y':
		p = 2
	case 'o':
		p = 1
	}

	return
}
