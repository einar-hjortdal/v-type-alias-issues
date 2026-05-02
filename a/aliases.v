module a

import b

pub type ID = b.ID

pub fn new_id(return_error bool) !ID {
	return b.new_id(return_error) // problem 2: cannot use `!b.ID` as type `!.ID` in return argument
}

fn get_ids() ![]ID {
	mut res := []ID{len: 5}
	for i := 0; i < res.len; i++ {
		res[i] = new_id(false)!
	}
	return res
}

pub fn print_ids() ! {
	ids := get_ids()!
	b.print_ids(b.Params{
		ids: ids // problem 3: cannot assign to field `ids`: expected `?[]b.ID`, not `[].ID`
	})
}

