package day2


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
