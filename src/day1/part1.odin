package day1

import "core:slice"

find_3_most_commond_IDs :: proc(ids: []int) -> []int {
	if len(ids) == 0 {
		return nil
	}

	found := make(map[int]int)
	defer delete(found)

	for i in ids {
		found[i] += 1
	}

	// TODO: Handle alloc err
	entrs, _ := slice.map_entries(found)
	defer delete(entrs)

	slice.sort_by_cmp(entrs, proc(i, j: slice.Map_Entry(int, int)) -> slice.Ordering {
		switch {
		case i.value < j.value:
			return .Greater
		case i.value > j.value:
			return .Less
		}

		return .Equal
	})

	res := make([dynamic]int)

	for e, i in entrs {
		if i > 2 {
			break
		}

		append(&res, e.key)
	}

	slice.sort(res[:])

	return res[:]

}
