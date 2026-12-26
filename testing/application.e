note
	description: "test application root class"
	date: "$Date$"
	revision: "$Revision$"

class
	APPLICATION

create
	make

feature {NONE} -- Initialization

	make
			-- Run application.
		do
			(create {ELEMENT_TESTS}).test_all;
			(create {REFERENCE_EQUALITY_TESTS}).test_all;
			(create {OBJECT_STANDARD_EQUALITY_TESTS}).test_all;
			(create {OBJECT_EQUALITY_TESTS}).test_all;
			(create {OBJECT_DEEP_EQUALITY_TESTS}).test_all;
			(create {SET_EFFECTIVE_TESTS}).test_all;
			(create {SET_FAMILY_EFFECTIVE_TESTS}).test_all;
			(create {COMPLEMENT_SET_EFFECTIVE_TESTS}).test_all;
			(create {EFFECTIVE_NATURAL_NUMBER_TESTS}).test_all;
			(create {EFFECTIVE_NATURAL_SET_TESTS}).test_all;
			(create {EFFECTIVE_INTEGER_NUMBER_TESTS}).test_all;
			(create {EFFECTIVE_NATURAL_NUMBERS_TESTS}).test_all;
			(create {EFFECTIVE_INTEGER_SET_TESTS}).test_all;
			(create {EFFECTIVE_RATIONAL_NUMBER_TESTS}).test_all;
		end

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"

end
