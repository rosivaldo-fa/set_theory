note
	description: "Test suite for {EFFECTIVE_COMPLEMENT_SET}"
	author: "Rosivaldo F Alves"
	date: "$Date$"
	revision: "$Revision$"
	testing: "type/manual"

deferred class
	EFFECTIVE_COMPLEMENT_SET_TESTS [G]

inherit
	SET_TESTS [G]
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
			-- Test every routine of {EFFECTIVE_COMPLEMENT_SET}.
		note
			testing: "covers/{EFFECTIVE_COMPLEMENT_SET}"
		do
			Precursor {SET_TESTS}
			test_make
			test_reference_set
			test_out
			test_debug_output
			test_x_is_not_in_reference_set_and_p_x
			test_x_is_not_in_reference_set_implies_p_x
		end

feature -- Test routines (Initialization)

	test_make
			-- Test {EFFECTIVE_COMPLEMENT_SET}.make.
		note
			testing: "covers/{EFFECTIVE_COMPLEMENT_SET}.make"
		do
			assert (
					"make",
					attached (
						create {like set_to_be_tested}.make (create {EFFECTIVE_SET [G]})
					)
				)
		end

feature -- Test routines (Primitive)

	test_reference_set
			-- Test {EFFECTIVE_COMPLEMENT_SET}.reference_set.
		note
			testing: "covers/{EFFECTIVE_COMPLEMENT_SET}.reference_set"
		do
			assert ("reference_set", attached set_to_be_tested.reference_set)
		end

feature -- Test routines (Membership)

	test_has
			-- Test {EFFECTIVE_COMPLEMENT_SET}.has.
		note
			testing: "covers/{EFFECTIVE_COMPLEMENT_SET}.has"
		local
			s: like set_to_be_tested
		do
			s := set_to_be_tested
			assert ("s ∋ a", s ∋ a)

			s := s / a
			assert ("not (s ∋ a)", not (s ∋ a))
			s := set_to_be_tested
			assert ("has", s ∋ a ⇒ True)
		end

	test_does_not_have
			-- Test {EFFECTIVE_COMPLEMENT_SET}.does_not_have.
		note
			testing: "covers/{EFFECTIVE_COMPLEMENT_SET}.does_not_have"
		local
			s: like set_to_be_tested
		do
			s := set_to_be_tested / a
			assert ("s ∌ a", s ∌ a)
			create s.make (create {EFFECTIVE_SET [G]})
			assert ("not (s ∌ a)", not (s ∌ a))
			s := set_to_be_tested
			assert ("does_not_have", s ∌ a ⇒ True)
		end

feature -- Test routines (Quality)

	test_is_universe
			-- Test {EFFECTIVE_COMPLEMENT_SET}.is_universe.
		note
			testing: "covers/{EFFECTIVE_COMPLEMENT_SET}.is_universe"
		local
			s: like set_to_be_tested
		do
			s := set_to_be_tested / a
			assert ("not s.is_universe", s.is_universe = False)

			create s.make (create {EFFECTIVE_SET [G]})
			assert ("s.is_universe?", s.is_universe = True ⇒ True)
		end

feature -- Test routines (Output)

	test_out
			-- Test {EFFECTIVE_COMPLEMENT_SET}.out.
		note
			testing: "covers/{EFFECTIVE_COMPLEMENT_SET}.out"
		do
			assert ("out", attached set_to_be_tested.out)
		end

feature -- Test routines (Status report)

	test_debug_output
			-- Test {EFFECTIVE_COMPLEMENT_SET}.debug_output.
		note
			testing: "covers/{EFFECTIVE_COMPLEMENT_SET}.debug_output"
		do
			assert ("debug_output", attached set_to_be_tested.debug_output)
		end

feature -- Test routines (Quantifier)

	test_there_exists
			-- Test {COMPLEMENT_SET}.there_exists.
			-- Test {EFFECTIVE_COMPLEMENT_SET}.there_exists.
		note
			testing: "covers/{COMPLEMENT_SET}.there_exists"
			testing: "covers/{EFFECTIVE_COMPLEMENT_SET}.there_exists"
		local
			s0: EFFECTIVE_SET [G]
			s: like set_to_be_tested
		do
			create s0
			s0 := s0.extended (a, create {REFERENCE_EQUALITY [G]})
			s0 := s0.extended (b, create {REFERENCE_EQUALITY [G]})
			s0 := s0.extended (c, create {REFERENCE_EQUALITY [G]})
			s0 := s0.extended (d, create {REFERENCE_EQUALITY [G]})
			s := s0.u / c
			assert (
					"exists",
					s |∃ agent (x: G): BOOLEAN
						do
							Result := x /= c
						end = True
				)

			assert (
					"does not exist",
					s |∃ agent (x: G): BOOLEAN
						do
							Result := x = c
						end = False
				)
		end

	test_for_all
			-- Test {COMPLEMENT_SET}.for_all.
			-- Test {EFFECTIVE_COMPLEMENT_SET}.for_all.
		note
			testing: "covers/{COMPLEMENT_SET}.for_all"
			testing: "covers/{EFFECTIVE_COMPLEMENT_SET}.for_all"
		local
			s0: EFFECTIVE_SET [G]
			s: like set_to_be_tested
		do
			create s0
			s0 := s0.extended (a, create {REFERENCE_EQUALITY [G]})
			s0 := s0.extended (b, create {REFERENCE_EQUALITY [G]})
			s0 := s0.extended (c, create {REFERENCE_EQUALITY [G]})
			s0 := s0.extended (d, create {REFERENCE_EQUALITY [G]})
			s := s0.u / c
			assert (
					"for_all",
					s |∀ agent (x: G): BOOLEAN
						do
							Result := x /= c
						end = True
				)

			assert (
					"not for_all",
					s |∀ agent (x: G): BOOLEAN
						do
							Result := x = c
						end = False
				)
		end

	test_x_is_not_in_reference_set_and_p_x
			-- Test {COMPLEMENT_SET}.x_is_not_in_reference_set_and_p_x.
			-- Test {EFFECTIVE_COMPLEMENT_SET}.x_is_not_in_reference_set_and_p_x.
		note
			testing: "covers/{COMPLEMENT_SET}.x_is_not_in_reference_set_and_p_x"
			testing: "covers/{EFFECTIVE_COMPLEMENT_SET}.x_is_not_in_reference_set_and_p_x"
		local
			s0: EFFECTIVE_SET [G]
			s: like set_to_be_tested
		do
			create s0
			s0 := s0.extended (a, create {REFERENCE_EQUALITY [G]})
			s0 := s0.extended (b, create {REFERENCE_EQUALITY [G]})
			s0 := s0.extended (c, create {REFERENCE_EQUALITY [G]})
			s0 := s0.extended (d, create {REFERENCE_EQUALITY [G]})
			s := s0.u / a
			assert (
					"outside",
					s.x_is_not_in_reference_set_and_p_x (agent (s.reference_set).does_not_have, b)
				)

			s := s.prunned (b)
			assert (
					"inside",
					not s.x_is_not_in_reference_set_and_p_x (agent (s.reference_set).has, b)
				)
		end

	test_x_is_not_in_reference_set_implies_p_x
			-- Test {COMPLEMENT_SET}.x_is_not_in_reference_set_implies_p_x.
			-- Test {EFFECTIVE_COMPLEMENT_SET}.x_is_not_in_reference_set_implies_p_x.
		note
			testing: "covers/{COMPLEMENT_SET}.x_is_not_in_reference_set_implies_p_x"
			testing: "covers/{EFFECTIVE_COMPLEMENT_SET}.x_is_not_in_reference_set_implies_p_x"
		local
			s0: EFFECTIVE_SET [G]
			s: like set_to_be_tested
		do
			create s0
			s0 := s0.extended (a, create {REFERENCE_EQUALITY [G]})
			s0 := s0.extended (b, create {REFERENCE_EQUALITY [G]})
			s0 := s0.extended (c, create {REFERENCE_EQUALITY [G]})
			s0 := s0.extended (d, create {REFERENCE_EQUALITY [G]})
			s := s0.u / a
			assert (
					"outside",
					s.x_is_not_in_reference_set_implies_p_x (agent (s.reference_set).does_not_have, b)
				)

			s := s.prunned (b)
			assert (
					"inside",
					s.x_is_not_in_reference_set_implies_p_x (agent (s.reference_set).has, a)
				)
		end

feature -- Factory (element to be tested)

	set_to_be_tested: EFFECTIVE_COMPLEMENT_SET [G]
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
