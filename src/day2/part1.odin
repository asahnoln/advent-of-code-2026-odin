package day2


travel_length :: proc(p: string) -> (l: int) {
	ptrn := "roygbv"

	for pc in transmute([]byte)p {
		c: byte
		for pc != c {
			l += 1
			c = ptrn[l % len(ptrn)]
		}
	}

	return l
}
