note
	description: "Test suite for {EFFECTIVE_INTEGER_NUMBERS}"
	author: "Rosivaldo F Alves"
	date: "$Date$"
	revision: "$Revision$"
	testing: "type/manual"

class
	EFFECTIVE_INTEGER_NUMBERS_TESTS

inherit
	INTEGER_NUMBERS_TESTS
		redefine
			test_all,
			test_extended,
			test_prunned,
			test_there_exists,
			test_for_all
		end

feature -- Test routines (All)

	test_all
			-- Test every routine of {EFFECTIVE_INTEGER_NUMBERS}.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBERS}"
		do
			Precursor {INTEGER_NUMBERS_TESTS}
			test_out
			test_out
		end

feature -- Test routines (Construction)

	test_extended
			-- Test {INTEGER_NUMBERS}.extended.
			-- Test {EFFECTIVE_INTEGER_NUMBERS}.extended.
		note
			testing: "covers/{INTEGER_NUMBERS}.extended"
			testing: "covers/{EFFECTIVE_INTEGER_NUMBERS}.extended"
		do
			Precursor {INTEGER_NUMBERS_TESTS}
		end

	test_prunned
			-- Test {EFFECTIVE_INTEGER_NUMBERS}.prunned.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBERS}.prunned"
		do
			Precursor {INTEGER_NUMBERS_TESTS}
		end

feature -- Test routines (Output)

	test_out
			-- Test {EFFECTIVE_INTEGER_NUMBERS}.out.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBERS}.out"
		do
			assert ("out", attached universe_to_be_tested.out)
		end

feature -- Test routines (Status report)

	test_debug_output
			-- Test {EFFECTIVE_INTEGER_NUMBERS}.debug_output.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBERS}.debug_output"
		do
			assert ("debug_output", attached universe_to_be_tested.debug_output)
		end

feature -- Test routines (Quantifier)

	test_there_exists
			-- Test {EFFECTIVE_INTEGER_NUMBERS}.there_exists.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBERS}.there_exists"
		do
			Precursor {INTEGER_NUMBERS_TESTS}
		end

	test_for_all
			-- Test {EFFECTIVE_INTEGER_NUMBERS}.for_all.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBERS}.for_all"
		do
			Precursor {INTEGER_NUMBERS_TESTS}
		end

feature -- Factory (element to be tested)

	universe_to_be_tested: EFFECTIVE_INTEGER_NUMBERS
			-- Universe meant to be under tests
		once
			create Result
		ensure then
			class
		end

feature -- Factory

	i1: EFFECTIVE_INTEGER_NUMBER
			-- <Precursor>
		once
			Result := 1
		ensure then
			class
		end

	i2: EFFECTIVE_INTEGER_NUMBER
			-- <Precursor>
		once
			Result := -1
		ensure then
			class
		end

	i3: EFFECTIVE_INTEGER_NUMBER
			-- <Precursor>
		once
			Result := 2
		ensure then
			class
		end

	i4: EFFECTIVE_INTEGER_NUMBER
			-- <Precursor>
		once
			Result := -2
		ensure then
			class
		end

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"

end
