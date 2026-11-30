note
	description: "Test suite for {INTEGER_NUMBERS}"
	author: "Rosivaldo F Alves"
	date: "$Date$"
	revision: "$Revision$"
	testing: "type/manual"

deferred class
	INTEGER_NUMBERS_TESTS

inherit
	INTEGER_SET_TESTS
		rename
			set_to_be_tested as universe_to_be_tested
		end

feature -- Factory (element to be tested)

	universe_to_be_tested: INTEGER_NUMBERS
			-- Universe meant to be under tests
		deferred
		end

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"

end
