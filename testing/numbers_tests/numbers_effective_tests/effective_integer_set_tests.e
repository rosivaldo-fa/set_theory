note
	description: "Test suite for {EFFECTIVE_INTEGER_SET}"
	author: "Rosivaldo F Alves"
	date: "$Date$"
	revision: "$Revision$"
	testing: "type/manual"

class
	EFFECTIVE_INTEGER_SET_TESTS

inherit
	INTEGER_SET_TESTS
		redefine
			test_all,
			test_has,
			test_does_not_have,
			test_set_extended,
			test_extended,
			test_prunned,
			test_n,
			test_integer_numbers,
			test_is_universe,
			test_there_exists
		end

feature -- Test routines (All)

	test_all
			-- Test every routine of {EFFECTIVE_INTEGER_SET}.
		note
			testing: "covers/{EFFECTIVE_INTEGER_SET}"
		do
			Precursor {INTEGER_SET_TESTS}
			test_default_create
			test_make_extended
			test_given_element
			test_subset
			test_out
			test_debug_output
		end

feature -- Test routines (Initialization)

	test_default_create
			-- Test {EFFECTIVE_INTEGER_SET}.default_create.
		note
			testing: "covers/{EFFECTIVE_INTEGER_SET}.default_create"
		do
			assert ("default_create", attached (create {like set_to_be_tested}))
		end

	test_make_extended
			-- Test {EFFECTIVE_INTEGER_SET}.make_extended.
		note
			testing: "covers/{EFFECTIVE_INTEGER_SET}.make_extended"
		do
			assert (
					"make_extended",
					attached (
						create {like set_to_be_tested}.make_extended (i1, set_to_be_tested)
					)
				)
		end

feature -- Test routines (Primitive)

	test_given_element
			-- Test {EFFECTIVE_INTEGER_SET}.given_element.
		note
			testing: "covers/{EFFECTIVE_INTEGER_SET}.given_element"
		local
			s: like set_to_be_tested
		do
			create s
			s := s & i1
			assert ("{i1} /= {}", s.subset /= s)
			assert ("{i1}", s.given_element ≍ i1)

			s := s & i2.standard_twin
			assert ("{i1,i2} /= {}", s.subset /= s)
			assert ("{i1,i2}", s.given_element ≍ i2)

			s := s & i3.twin
			assert ("{i1,i2,i3} /= {}", s.subset /= s)
			assert ("{i1,i2,i3}", s.given_element ≍ i3)

			s := s & i4.deep_twin
			assert ("{i1,i2,i3,i4} /= {}", s.subset /= s)
			assert ("{i1,i2,i3,i4}", s.given_element ≍ i4)
		end

	test_subset
			-- Test {EFFECTIVE_INTEGER_SET}.subset.
		note
			testing: "covers/{EFFECTIVE_INTEGER_SET}.subset"
		local
			s: like set_to_be_tested
		do
			create s
			assert ("{}", s = s.subset)

			s := s & i1
			assert ("{i1}", s /= s.subset)
		end

feature -- Test routines (Membership)

	test_has
			-- Test {EFFECTIVE_INTEGER_SET}.has.
		note
			testing: "covers/{EFFECTIVE_INTEGER_SET}.has"
		local
			s: like set_to_be_tested
		do
			Precursor {INTEGER_SET_TESTS}

			s := set_to_be_tested.prunned (i1)
			assert ("not (s ∋ i1)", not (s ∋ i1))
		end

	test_does_not_have
			-- <Precursor>
			-- Test {EFFECTIVE_INTEGER_SET}.does_not_have.
		note
			testing: "covers/{SET}.does_not_have"
			testing: "covers/{INTEGER_SET}.does_not_have"
			testing: "covers/{EFFECTIVE_INTEGER_SET}.does_not_have"
		local
			s: like set_to_be_tested
		do
			Precursor {INTEGER_SET_TESTS}

			s := set_to_be_tested.prunned (i1)
			assert ("s ∌ i1", s ∌ i1)
		end

feature -- Test routines (Construction)

	test_set_extended
			-- Test {EFFECTIVE_INTEGER_SET}.set_extended.
		note
			testing: "covers/{EFFECTIVE_INTEGER_SET}.set_extended"
		do
			Precursor {INTEGER_SET_TESTS}
		end

	test_extended
			-- Test {EFFECTIVE_INTEGER_SET}.extended.
		note
			testing: "covers/{EFFECTIVE_INTEGER_SET}.extended"
		do
			Precursor {INTEGER_SET_TESTS}
		end

	test_prunned
			-- Test {EFFECTIVE_INTEGER_SET}.prunned.
		note
			testing: "covers/{EFFECTIVE_INTEGER_SET}.prunned"
		do
			Precursor {INTEGER_SET_TESTS}
		end

feature -- Test routines (Access)

	test_n
			-- Test {EFFECTIVE_INTEGER_SET}.n.
		note
			testing: "covers/{EFFECTIVE_INTEGER_SET}.n"
		do
			Precursor {INTEGER_SET_TESTS}
		end

	test_integer_numbers
			-- Test {EFFECTIVE_INTEGER_SET}.integer_numbers.
		note
			testing: "covers/{EFFECTIVE_INTEGER_SET}.integer_numbers"
		do
			Precursor {INTEGER_SET_TESTS}
		end

feature -- Test routines (Quality)

	test_is_universe
			-- Test {EFFECTIVE_INTEGER_SET}.is_universe.
		note
			testing: "covers/{EFFECTIVE_INTEGER_SET}.is_universe"
		local
			s: like set_to_be_tested
		do
			Precursor {INTEGER_SET_TESTS}

			s := set_to_be_tested / i1
			assert ("not s.is_universe", not s.is_universe)

			⟳ i: ({EFFECTIVE_INTEGER_NUMBER}.Min_value.value |..| {EFFECTIVE_INTEGER_NUMBER}.Max_value.value) ¦
				s := s & create {EFFECTIVE_INTEGER_NUMBER}.make (i)
				⟲
			assert ("s.is_universe", s.is_universe)
		end

feature -- Test routines (Output)

	test_out
			-- Test {EFFECTIVE_INTEGER_SET}.out.
		note
			testing: "covers/{EFFECTIVE_INTEGER_SET}.out"
		local
			s: like set_to_be_tested
		do
			create s
			assert ("{}", s.out ~ "{}")

			s := s & i1
			assert ("i1", s.out ~ "{" + i1.out + "}")

			s := s & i2
			assert ("{i2,i1}", s.out ~ "{" + i2.out + "," + i1.out + "}")

			s := s & i3
			assert ("{i3,i2,i1}", s.out ~ "{" + i3.out + "," + i2.out + "," + i1.out + "}")

			s := set_to_be_tested
			assert ("out", attached s.out)
		end


feature -- Test routines (Status report)

	test_debug_output
			-- Test {EFFECTIVE_INTEGER_SET}.debug_output.
		note
			testing: "covers/{EFFECTIVE_INTEGER_SET}.debug_output"
		local
			s: like set_to_be_tested
			s_debug_output: STRING_32
		do
			create s
			assert ("{}", s.debug_output ~ {STRING_32} "{}")

			s := s & i1
			s_debug_output := s.debug_output
			assert ("{i1}", s_debug_output ~ {STRING_32} "{" + i1.out + "}")

			s := s & i2
			s_debug_output := s.debug_output
			assert ("{i1,i2}", s_debug_output ~ {STRING_32} "{" + i1.out + "," + i2.out + "}")

			s := s & i3
			s_debug_output := s.debug_output
			assert ("{i1,i2,i3}", s_debug_output ~ {STRING_32} "{" + i1.out + "," + i2.out + "," + i3.out + "}")

			s := set_to_be_tested
			assert ("debug_output", attached s.debug_output)
		end

feature -- Test routines (Quantifier)

	test_there_exists
			-- Test {EFFECTIVE_INTEGER_SET}.there_exists.
		note
			testing: "covers/{EFFECTIVE_INTEGER_SET}.there_exists"
		do
			Precursor {INTEGER_SET_TESTS}
		end

feature -- Factory (element to be tested)

	set_to_be_tested: EFFECTIVE_INTEGER_SET
			-- <Precursor>
		do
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
