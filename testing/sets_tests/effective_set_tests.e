note
	description: "Test suite for {EFFECTIVE_SET}"
	author: "Rosivaldo F Alves"
	date: "$Date$"
	revision: "$Revision$"
	testing: "type/manual"

deferred class
	EFFECTIVE_SET_TESTS [G]

inherit
	SET_TESTS [G]
		redefine
			test_all
--			test_is_universe
		end

feature -- Test routines (All)

	test_all
			-- Test every routine of {EFFECTIVE_SET}.
		note
			testing: "covers/{EFFECTIVE_SET}"
		do
			Precursor {SET_TESTS}
			test_default_create
			test_make_extended
			test_element_out
			test_out
			test_debug_output
			test_given_element
			test_eq
			test_subset
			test_given_element_storage
		end

feature -- Test routines (Initialization)

	test_default_create
			-- Test {EFFECTIVE_SET}.default_create.
		note
			testing: "covers/{EFFECTIVE_SET}.default_create"
		do
			assert ("default_create", attached (create {like set_to_be_tested}))
		end

	test_make_extended
			-- Test {EFFECTIVE_SET}.make_extended.
		note
			testing: "covers/{EFFECTIVE_SET}.make_extended"
		do
			assert (
					"make_extended",
					attached (
						create {like set_to_be_tested}.make_extended (a, create {REFERENCE_EQUALITY [G]}, set_to_be_tested)
					)
				)
		end

feature -- Test routines (Primitive)

	test_given_element
			-- Test {EFFECTIVE_SET}.given_element.
		note
			testing: "covers/{EFFECTIVE_SET}.given_element"
			eis: "name=Inconsistent results of {detachable separate CHARACTER_REF}.twin", "protocol=URI", "src=https://support.eiffel.com/report_detail/19952", "tag=bug, separate, compiler, SCOOP"
		local
			s, old_s: like set_to_be_tested
			abc_failed, abcd_failed: BOOLEAN
		do
			if not (abc_failed or abcd_failed) then
				create s
				s := s.extended (a, create {REFERENCE_EQUALITY [G]})
				assert ("{a} /= {}", s.subset /= s)
				assert ("{a}", s.given_element = a)

				separate b as sep_b do
					s := s.extended (sep_b.standard_twin, create {OBJECT_STANDARD_EQUALITY [G]})
				end
				assert ("{a,b} /= {}", s.subset /= s)
				check attached s.eq as s_eq then -- s.subset /= s and {EFFECTIVE_SET} invariant
					assert ("{a,b}", s_eq (s.given_element, b))
				end
			else
				s := old_s
			end

			if not abcd_failed then
				separate c as sep_c do
					old_s := s
					check attached s then -- s has been set on a previous interation.
						s := s.extended (sep_c.twin, create {OBJECT_EQUALITY [G]})
					end
				end
				assert ("{a,b,c} /= {}", s.subset /= s)
				check attached s.eq as s_eq then -- s.subset /= s and {EFFECTIVE_SET} invariant
					assert ("{a,b,c}", s_eq (s.given_element, c))
				end
			else
				s := old_s
			end

			separate d as sep_d do
				old_s := s
				check attached s then -- s has been set on a previous interation.
					s := s.extended (sep_d.deep_twin, create {OBJECT_DEEP_EQUALITY [G]})
				end
				assert ("{a,b,c,d} /= {}", s.subset /= s)
				check attached s.eq as s_eq then -- s.subset /= s and {EFFECTIVE_SET} invariant
					assert ("{a,b,c,d}", s_eq (s.given_element, d))
				end
			end
		rescue
			if {EXCEPTIONS}.tag_name ~ "{a,b,c}" then
				abc_failed := True -- Please have a look at EIS entry above.
				retry
			elseif {EXCEPTIONS}.tag_name ~ "{a,b,c,d}" then
				abcd_failed := True -- Please have a look at EIS entry above.
				retry
			end
		end

	test_eq
			-- Test {EFFECTIVE_SET}.eq.
		note
			testing: "covers/{EFFECTIVE_SET}.eq"
		local
			s: like set_to_be_tested
		do
			create s
			assert ("{}", s.eq = Void)

			s := s.extended (a, create {REFERENCE_EQUALITY [G]})
			assert ("{Void}", attached {REFERENCE_EQUALITY [G]} s.eq)
		end

	test_subset
			-- Test {EFFECTIVE_SET}.subset.
		note
			testing: "covers/{EFFECTIVE_SET}.subset"
		local
			s: like set_to_be_tested
		do
			create s
			assert ("{}", s = s.subset)

			s := s.extended (a, create {REFERENCE_EQUALITY [G]})
			assert ("{Void}", s /= s.subset)
		end

--feature -- Test routines (Quality)

--	test_is_universe
--			-- <Precursor>
--			-- Test {EFFECTIVE_SET}.is_universe.
--		note
--			testing: "covers/{SET}.is_universe"
--			testing: "covers/{EFFECTIVE_SET}.is_universe"
--		local
--			s: like set_to_be_tested
--			eq: REFERENCE_EQUALITY [G]
--		do
--			s := set_to_be_tested / a
--			assert ("not s.is_universe", s.is_universe = False)

--			create eq
--			s := s.extended (a, eq)
--			s := s.extended (b, eq)
--			s := s.extended (c, eq)
--			s := s.extended (d, eq)
--			assert ("s.is_universe?", s.is_universe = True ⇒ True)
--		end

feature -- Test routines (Output)

	test_element_out
			-- Test {EFFECTIVE_SET}.element_out.
		note
			testing: "covers/{EFFECTIVE_SET}.element_out"
			eis: "name=Inconsistent results of {detachable separate CHARACTER_REF}.twin", "protocol=URI", "src=https://support.eiffel.com/report_detail/19952", "tag=bug, separate, compiler, SCOOP"
		local
			s: like set_to_be_tested
			c_failed: BOOLEAN
		do
			if not c_failed then
				s := set_to_be_tested
				separate a as sep_a do
					assert ("a", s.element_out (a) ~ if attached sep_a then sep_a.out else "Void" end)
				end

				separate b as sep_b do
					assert ("b", s.element_out (b) ~ if attached sep_b then sep_b.out else "Void" end)
				end
			else
				check
						-- s was set on a previous iteration.
					attached s
				then
				end
			end

			separate c as sep_c do
				assert ("c", s.element_out (c) ~ if attached sep_c then sep_c.out else "Void" end)
			end
		rescue
			if {EXCEPTIONS}.tag_name ~ "c" then
				c_failed := True -- Please have a look at EIS entry above.
				retry
			end
		end

	test_out
			-- Test {EFFECTIVE_SET}.out.
		note
			testing: "covers/{EFFECTIVE_SET}.out"
		local
			s: like set_to_be_tested
			eq: REFERENCE_EQUALITY [G]
			s_out: STRING
		do
			create eq
			create s
			assert ("{}", s.out ~ "{}")

			s := s.extended (a, eq)
			s_out := s.out
			assert ("a", s_out ~ {UTF_CONVERTER}.string_32_to_utf_8_string_8 ("{} ∪ {") + s.element_out (a) + "}")

			s := s.extended (b, eq)
			s_out := s.out
			assert ("{a,b}", s_out ~ {UTF_CONVERTER}.string_32_to_utf_8_string_8 ("{} ∪ {") + s.element_out (a) +
						{UTF_CONVERTER}.string_32_to_utf_8_string_8 ("} ∪ {") + s.element_out (b) + "}"
				)

			s := s.extended (c, eq)
			s_out := s.out
			assert ("{a,b,c}", s_out ~ {UTF_CONVERTER}.string_32_to_utf_8_string_8 ("{} ∪ {") + s.element_out (a) +
						{UTF_CONVERTER}.string_32_to_utf_8_string_8 ("} ∪ {") + s.element_out (b) + {UTF_CONVERTER}.string_32_to_utf_8_string_8 ("} ∪ {") +
						s.element_out (c) + "}"
				)

			s := set_to_be_tested
			assert ("out", attached s.out)
		end

feature -- Test routines (Status report)

	test_debug_output
			-- Test {EFFECTIVE_SET}.debug_output.
		note
			testing: "covers/{EFFECTIVE_SET}.debug_output"
		local
			eq: REFERENCE_EQUALITY [G]
			s: like set_to_be_tested
			s_debug_output: STRING_32
		do
			create eq
			create s
			assert ("{}", s.debug_output ~ {STRING_32} "{}")

			s := s.extended (a, eq)
			s_debug_output := s.debug_output
			assert ("{a}", s_debug_output ~ {STRING_32} "{} ∪ {" + {UTF_CONVERTER}.utf_8_string_8_to_string_32 (s.element_out (a)) + "}")

			s := s.extended (b, eq)
			s_debug_output := s.debug_output
			assert (
				"{a,b}",
				s_debug_output ~ {STRING_32} "{} ∪ {" + {UTF_CONVERTER}.utf_8_string_8_to_string_32 (s.element_out (a)) + "} ∪ {" +
					{UTF_CONVERTER}.utf_8_string_8_to_string_32 (s.element_out (b)) + "}"
				)

			s := s.extended (c, eq)
			s_debug_output := s.debug_output
			assert (
				"{a,b,c}",
				s_debug_output ~ {STRING_32} "{} ∪ {" + {UTF_CONVERTER}.utf_8_string_8_to_string_32 (s.element_out (a)) + "} ∪ {" +
					{UTF_CONVERTER}.utf_8_string_8_to_string_32 (s.element_out (b)) + "} ∪ {" +
					{UTF_CONVERTER}.utf_8_string_8_to_string_32 (s.element_out (c)) + "}")

			s := set_to_be_tested
			assert ("debug_output", attached s.debug_output)
		end

feature -- Test routines (Implementation)

	test_given_element_storage
			-- Test {EFFECTIVE_SET}.given_element_storage.
		note
			testing: "covers/{EFFECTIVE_SET}.given_element_storage"
			eis: "name=Inconsistent results of {detachable separate CHARACTER_REF}.twin", "protocol=URI", "src=https://support.eiffel.com/report_detail/19952", "tag=bug, separate, compiler, SCOOP"
		local
			s: like exposed_set_to_be_tested
			abc_failed, abcd_failed: BOOLEAN
		do
			if not (abc_failed or abcd_failed) then
				create s
				assert ("{}", not attached s.given_element_storage)

				s := s.extended (a, create {REFERENCE_EQUALITY [G]})
				check attached s.given_element_storage as s_given_element_storage then
					assert ("{a}", s_given_element_storage.item = a)
				end

				separate b as sep_b do
					s := s.extended (sep_b.standard_twin, create {OBJECT_STANDARD_EQUALITY [G]})
					assert ("{a,b} /= {}", s.subset /= s)
					check attached s.given_element_storage as s_given_element_storage then
						check attached s.eq as s_eq then -- s.subset /= s and {EFFECTIVE_SET} invariant
							assert ("{a,b}", s_eq (s_given_element_storage.item, b))
						end
					end
				end
			else
				check attached s then -- s has been set on a previous iteration.
					s := s.subset
				end
			end

			if not abcd_failed then
				separate c as sep_c do
					s := s.extended (sep_c.twin, create {OBJECT_EQUALITY [G]})
					assert ("{a,b,c} /= {}", s.subset /= s)
					check attached s.given_element_storage as s_given_element_storage then
						check attached s.eq as s_eq then -- s.subset /= s and {EFFECTIVE_SET} invariant
							assert ("{a,b,c}", s_eq (s_given_element_storage.item, c))
						end
					end
				end
			else
				s := s.subset
			end

			separate d as sep_d do
				s := s.extended (sep_d.deep_twin, create {OBJECT_DEEP_EQUALITY [G]})
				assert ("{a,b,c,d} /= {}", s.subset /= s)
				check attached s.given_element_storage as s_given_element_storage then
					check attached s.eq as s_eq then -- s.subset /= s and {EFFECTIVE_SET} invariant
						assert ("{a,b,c,d}", s_eq (s_given_element_storage.item, d))
					end
				end
			end
		rescue
			if {EXCEPTIONS}.tag_name ~ "{a,b,c}" then
				abc_failed := True -- Please have a look at EIS entry above.
				retry
			elseif {EXCEPTIONS}.tag_name ~ "{a,b,c,d}" then
				abcd_failed := True -- Please have a look at EIS entry above.
				retry
			end
		end

feature -- Factory (element to be tested)

	set_to_be_tested: EFFECTIVE_SET [G]
			-- <Precursor>
		do
			create Result
		ensure then
			class
		end

	exposed_set_to_be_tested: EXPOSED_SET [G]
			-- Exposed set meant to be under tests
		do
			create Result
		end

feature -- Factory

	a, b, c, d: G
			-- Auxiliary data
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
