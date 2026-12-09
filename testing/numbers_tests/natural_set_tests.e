note
	description: "Test suite for {NATURAL_SET}"
	author: "Rosivaldo F Alves"
	date: "$Date$"
	revision: "$Revision$"
	testing: "type/manual"

deferred class
	NATURAL_SET_TESTS

inherit
	SET_TESTS [NATURAL_NUMBER]
		rename
			test_extended as test_set_extended,
			test_u as test_n,
			test_universe as test_natural_numbers,
			a as n1,
			b as n2,
			c as n3,
			d as n4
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
			-- Test every routine of {NATURAL_SET}.
		note
			testing: "covers/{NATURAL_SET}"
		do
			Precursor {SET_TESTS}
			test_extended
			test_as_integer_set
			test_natural_number_is_in_integer_set
			test_integer_number_is_in_natural_set
		end

feature -- Test routines (Construction)

	test_extended
			-- Test {NATURAL_SET}.extended.
		note
			testing: "covers/{SET}.extended"
		local
			s: like set_to_be_tested
		do
			s := set_to_be_tested & n1
			assert ("{n1, ...}", s ∋ n1)
		end

feature -- Test routines (Membership)

	test_has
			-- <Precursor>
			-- Test {NATURAL_SET}.has.
		note
			testing: "covers/{SET}.has"
			testing: "covers/{NATURAL_SET}.has"
		local
			s: like set_to_be_tested
		do
			s := set_to_be_tested & n1
			assert ("s ∋ n1", s ∋ n1)

			s := set_to_be_tested
			assert ("has", s ∋ n1 ⇒ True)
		end

	test_does_not_have
			-- <Precursor>
			-- Test {NATURAL_SET}.does_not_have.
		note
			testing: "covers/{SET}.does_not_have"
			testing: "covers/{NATURAL_SET}.does_not_have"
		local
			s: like set_to_be_tested
		do
			s := set_to_be_tested & n1
			assert ("not (s ∌ n1)", not (s ∌ n1))

			s := set_to_be_tested
			assert ("does_not_have", s ∌ n1 ⇒ True)
		end

feature -- Test routines (Quality)

	test_is_universe
			-- <Precursor>
			-- Test {NATURAL_SET}.is_universe.
		note
			testing: "covers/{SET}.is_universe"
			testing: "covers/{NATURAL_SET}.is_universe"
		local
			s: like set_to_be_tested
		do
			s := set_to_be_tested
			assert ("s.is_universe?", s.is_universe = True ⇒ True)
		end

feature -- Test routines (Quantifier)

	test_there_exists
			-- <Precursor>
			-- Test {NATURAL_SET}.there_exists.
		note
			testing: "covers/{SET}.there_exists"
			testing: "covers/{NATURAL_SET}.there_exists"
		local
			s: like set_to_be_tested
		do
			s := set_to_be_tested & n4
			assert (
					"exists",
					s |∃ agent (m: NATURAL_NUMBER): BOOLEAN
						do
							Result := m ≍ n4
						end = True
				)
		end

	test_for_all
			-- <Precursor>
			-- Test {NATURAL_SET}.for_all.
		note
			testing: "covers/{SET}.for_all"
			testing: "covers/{NATURAL_SET}.for_all"
		local
			s: like set_to_be_tested
		do
			s := set_to_be_tested & n4
			assert (
					"not for_all",
					s |∀ agent (m: NATURAL_NUMBER): BOOLEAN
						do
							Result := m ≭ n4
						end = False
				)

			assert (
					"for_all",
					s |∀ agent (m: NATURAL_NUMBER; ia_s: like set_to_be_tested): BOOLEAN
						do
							Result := m ∈ ia_s
						end (?, s) = True
				)
		end

feature -- Test routines (Conversion)

	test_as_integer_set
			-- Test {NATURAL_SET}.as_integer_set.
		note
			testing: "covers/{NATURAL_SET}.as_integer_set"
		local
			ns: like set_to_be_tested
			i_s: INTEGER_SET
		do
			ns := set_to_be_tested & n1 & n2
			i_s := ns.as_integer_set
			assert ("i_s ∋ n1", i_s ∋ n1)
			assert ("i_s ∋ n2", i_s ∋ n2)
			assert ("ns ∌ n3 ⇒ i_s ∌ n3", ns ∌ n3 ⇒ i_s ∌ n3)
			assert ("ns ∌ n4 ⇒ i_s ∌ n4", ns ∌ n4 ⇒ i_s ∌ n4)
		end

	test_natural_number_is_in_integer_set
			-- Test {NATURAL_SET}.natural_number_is_in_integer_set.
		note
			testing: "covers/{NATURAL_SET}.natural_number_is_in_integer_set"
		local
			i_s: INTEGER_SET
			s: like set_to_be_tested
		do
			create {EFFECTIVE_INTEGER_SET} i_s
			i_s := i_s & n1
			s := set_to_be_tested
			assert ("n1 ∈ i_s", s.natural_number_is_in_integer_set (n1, i_s))
			assert ("n2 ∉ i_s", not s.natural_number_is_in_integer_set (n2, i_s))
		end

	test_integer_number_is_in_natural_set
			-- Test {NATURAL_SET}.integer_number_is_in_natural_set.
		note
			testing: "covers/{NATURAL_SET}.integer_number_is_in_natural_set"
		local
			s: like set_to_be_tested
			s1: SET [NATURAL_NUMBER]
		do
			s := set_to_be_tested & n1
			assert ("n1 ∈ s", s.integer_number_is_in_natural_set (n1, s))

			s1 := s / n2
			assert ("n2 ∉ s1", not s.integer_number_is_in_natural_set (n2, s1))
		end

feature -- Factory (element to be tested)

	set_to_be_tested: NATURAL_SET
			-- Set meant to be under tests
		deferred
		end

feature -- Factory

	n1, n2, n3, n4: NATURAL_NUMBER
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
