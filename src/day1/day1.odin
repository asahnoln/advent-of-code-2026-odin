package day1

import "core:slice"

N_ITEMS :: 3

find_3_most_commond_IDs :: proc(ids: []int) -> []int {
	return find_3_ids_base(ids)
}

find_3_least_commond_IDs :: proc(ids: []int) -> []int {
	return find_3_ids_base(ids, true)
}

@(private)
find_3_ids_base :: proc(ids: []int, reverse := false) -> []int {
	entrs := sort_by_repeat(ids)
	defer delete(entrs)

	if reverse {
		slice.reverse(entrs)
	}

	return n_items(entrs, N_ITEMS)
}

@(private)
n_items :: proc(entrs: []slice.Map_Entry(int, int), n: int) -> []int {
	res := make([dynamic]int)

	for e, i in entrs {
		if i > n - 1 {
			break
		}

		append(&res, e.key)
	}

	return res[:]
}

@(private)
sort_by_repeat :: proc(ids: []int) -> []slice.Map_Entry(int, int) {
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

	slice.reverse_sort_by_cmp(entrs, proc(i, j: slice.Map_Entry(int, int)) -> slice.Ordering {
		switch {
		case i.value > j.value:
			return .Greater
		case i.value < j.value:
			return .Less
		}

		return .Equal
	})

	return entrs
}
