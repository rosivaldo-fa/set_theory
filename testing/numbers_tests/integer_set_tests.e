note
	description: "Test suite for {INTEGER_SET}"
	author: "Rosivaldo F Alves"
	date: "$Date$"
	revision: "$Revision$"
	testing: "type/manual"

deferred class
	INTEGER_SET_TESTS

inherit
	SET_TESTS [INTEGER_NUMBER]
		rename
			test_extended as test_set_extended,
			test_u as test_n,
			test_universe as test_integer_numbers,
			a as i1,
			b as i2,
			c as i3,
			d as i4
		redefine
			test_all,
			test_has,
			test_does_not_have,
			test_is_universe,
			test_there_exists,
			test_for_all
		end

feature -- Test routines (All)

	test_all
			-- Test every routine of {INTEGER_SET}.
		note
			testing: "covers/{INTEGER_SET}"
		do
			Precursor {SET_TESTS}
			test_extended
		end

feature -- Test routines (Construction)

	test_extended
			-- Test {INTEGER_SET}.extended.
		note
			testing: "covers/{SET}.extended"
		local
			s: like set_to_be_tested
		do
			s := set_to_be_tested & i1
			assert ("{i1, ...}", s ∋ i1)
		end

feature -- Test routines (Membership)

	test_has
			-- <Precursor>
			-- Test {INTEGER_SET}.has.
		note
			testing: "covers/{SET}.has"
			testing: "covers/{INTEGER_SET}.has"
		local
			s: like set_to_be_tested
		do
			s := set_to_be_tested & i1
			assert ("s ∋ i1", s ∋ i1)

			s := set_to_be_tested
			assert ("has", s ∋ i1 ⇒ True)
		end

	test_does_not_have
			-- <Precursor>
			-- Test {INTEGER_SET}.does_not_have.
		note
			testing: "covers/{SET}.does_not_have"
			testing: "covers/{INTEGER_SET}.does_not_have"
		local
			s: like set_to_be_tested
		do
			s := set_to_be_tested & i1
			assert ("not (s ∌ i1)", not (s ∌ i1))

			s := set_to_be_tested
			assert ("does_not_have", s ∌ i1 ⇒ True)
		end

feature -- Test routines (Quality)

	test_is_universe
			-- <Precursor>
			-- Test {INTEGER_SET}.is_universe.
		note
			testing: "covers/{SET}.is_universe"
			testing: "covers/{INTEGER_SET}.is_universe"
		local
			s: like set_to_be_tested
		do
			s := set_to_be_tested
			assert ("s.is_universe?", s.is_universe = True ⇒ True)
		end

feature -- Test routines (Quantifier)

	test_there_exists
			-- <Precursor>
			-- Test {INTEGER_SET}.there_exists.
		note
			testing: "covers/{SET}.there_exists"
			testing: "covers/{INTEGER_SET}.there_exists"
		local
			s: like set_to_be_tested
		do
			s := set_to_be_tested & i4
			assert (
				"exists",
				s |∃ agent (i: INTEGER_NUMBER): BOOLEAN
					do
						Result := i ≍ i4
					end = True
				)
		end

	test_for_all
			-- <Precursor>
			-- Test {INTEGER_SET}.for_all.
		note
			testing: "covers/{SET}.for_all"
			testing: "covers/{INTEGER_SET}.for_all"
		local
			s: like set_to_be_tested
		do
			s := set_to_be_tested & i4
			assert (
				"not for_all",
				s |∀ agent (i: INTEGER_NUMBER): BOOLEAN
					do
						Result := i ≭ i4
					end = False
				)

			assert (
				"for_all",
				s |∀ agent (i: INTEGER_NUMBER; ia_s: like set_to_be_tested): BOOLEAN
					do
						Result := i ∈ ia_s
					end (?, s) = True
				)
		end

feature -- Factory (element to be tested)

	set_to_be_tested: INTEGER_SET
			-- Set meant to be under tests
		deferred
		end

feature -- Factory

	i1, i2, i3, i4: INTEGER_NUMBER
			-- <Precursor>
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
