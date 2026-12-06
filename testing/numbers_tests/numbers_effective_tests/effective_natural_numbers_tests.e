note
	description: "Test suite for {EFFECTIVE_NATURAL_NUMBERS}"
	author: "Rosivaldo F Alves"
	date: "$Date$"
	revision: "$Revision$"
	testing: "type/manual"

class
	EFFECTIVE_NATURAL_NUMBERS_TESTS

inherit
	NATURAL_NUMBERS_TESTS
		redefine
			test_all,
			test_extended,
			test_prunned,
			test_there_exists,
			test_for_all,
			test_as_integer_set
		end

feature -- Test routines (All)

	test_all
			-- Test every routine of {EFFECTIVE_NATURAL_NUMBERS}.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBERS}"
		do
			Precursor {NATURAL_NUMBERS_TESTS}
			test_out
			test_debug_output
		end

feature -- Test routines (Construction)

	test_extended
			-- Test {NATURAL_NUMBERS}.extended.
			-- Test {EFFECTIVE_NATURAL_NUMBERS}.extended.
		note
			testing: "covers/{NATURAL_NUMBERS}.extended"
			testing: "covers/{EFFECTIVE_NATURAL_NUMBERS}.extended"
		do
			Precursor {NATURAL_NUMBERS_TESTS}
		end

	test_prunned
			-- Test {EFFECTIVE_NATURAL_NUMBERS}.prunned.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBERS}.prunned"
		do
			Precursor {NATURAL_NUMBERS_TESTS}
		end

feature -- Test routines (Output)

	test_out
			-- Test {EFFECTIVE_NATURAL_NUMBERS}.out.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBERS}.out"
		do
			assert ("out", attached universe_to_be_tested.out)
		end

feature -- Test routines (Status report)

	test_debug_output
			-- Test {EFFECTIVE_NATURAL_NUMBERS}.debug_output.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBERS}.debug_output"
		do
			assert ("debug_output", attached universe_to_be_tested.debug_output)
		end

feature -- Test routines (Quantifier)

	test_there_exists
			-- Test {EFFECTIVE_NATURAL_NUMBERS}.there_exists.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBERS}.there_exists"
		do
			Precursor {NATURAL_NUMBERS_TESTS}
		end

	test_for_all
			-- Test {EFFECTIVE_NATURAL_NUMBERS}.for_all.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBERS}.for_all"
		do
			Precursor {NATURAL_NUMBERS_TESTS}
		end

feature -- Test routines (Conversion)

	test_as_integer_set
			-- Test {EFFECTIVE_NATURAL_NUMBERS}.as_integer_set.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBERS}.as_integer_set"
		local
			n: like universe_to_be_tested
		do
			Precursor {NATURAL_NUMBERS_TESTS}
			n := universe_to_be_tested
			assert ("as {INTEGER_SET}", attached n_as_integer_set (n))
			assert ("as {EFFECTIVE_INTEGER_SET}", attached n_as_effective_integer_set (n))
		end

feature -- Factory (element to be tested)

	universe_to_be_tested: EFFECTIVE_NATURAL_NUMBERS
			-- Universe meant to be under tests
		once
			create Result
		ensure then
			class
		end

feature -- Factory

	n1: EFFECTIVE_NATURAL_NUMBER
			-- <Precursor>
		once
			Result := {NATURAL} 1
		ensure then
			class
		end

	n2: EFFECTIVE_NATURAL_NUMBER
			-- <Precursor>
		once
			Result := {NATURAL} 2
		ensure then
			class
		end

	n3: EFFECTIVE_NATURAL_NUMBER
			-- <Precursor>
		once
			Result := {NATURAL} 3
		ensure then
			class
		end

	n4: EFFECTIVE_NATURAL_NUMBER
			-- <Precursor>
		once
			Result := {NATURAL} 4
		ensure then
			class
		end

feature -- Conversion

	n_as_integer_set (n: EFFECTIVE_NATURAL_NUMBERS): INTEGER_SET
			-- `n' converted to an {INTEGER_SET}
		do
			Result := n
		end

	n_as_effective_integer_set (n: EFFECTIVE_NATURAL_NUMBERS): EFFECTIVE_INTEGER_SET
			-- `n' converted to an {INTEGER_SET}
		do
			Result := n
		end

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"

end
