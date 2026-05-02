module b

import rand

pub struct ID {
	s string
}

pub fn new_id(return_error bool) !ID {
	if return_error {
		return error('an error')
	}
	return ID{
		s: rand.ascii(6)
	}
}

pub struct Params {
	ids ?[]ID
}

pub fn print_ids(p Params) {
	if ids := p.ids {
		for i := 0; i < ids.len; i++ {
			println(ids[i])
		}
	}
}

