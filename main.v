module main

import a

// problem 1: alias a.ID because main should not be allowed to import b
// note: this does not appear to be a bug
type ID = a.ID // type `a.ID` is an alias, use the original alias type `b.ID` instead

fn main() {
	println('Please see a.aliases.v and b.id.v for more issues')
}
