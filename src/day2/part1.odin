package day2


travel_length :: proc(p: string) -> int {
	ptrn := "roygbv"
	p_pos := 0

	i := 1
	for {
		defer i += 1

		c := ptrn[i % len(ptrn)]

		if c == p[p_pos] {
			p_pos += 1
			if p_pos == len(p) {
				break
			}
		}
	}

	return i - 1
}
