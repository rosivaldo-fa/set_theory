note
	description: "Minimal implementation of {NATURAL_SET}"
	author: "Rosivaldo F Alves"
	date: "$Date$"
	revision: "$Revision$"

class
	EFFECTIVE_NATURAL_SET

inherit
	NATURAL_SET
		redefine
			default_create,
			out
		end

	DEBUG_OUTPUT
		redefine
			default_create,
			out
		end

create
	default_create,
	make_extended

convert
	as_integer_set: {INTEGER_SET, EFFECTIVE_INTEGER_SET}

feature {NONE} -- Initialization

	default_create
			-- Create an empty set
		do
		ensure then
			is_empty: subset = Current
		end

	make_extended (m: NATURAL_NUMBER; s: EFFECTIVE_NATURAL_SET)
			-- Create a set whose `given_element' element and `subset' are, respectively, `m' and `s'.
		do
			subset := s
			create given_element_storage.put (m)
		ensure
			attached_storage: attached given_element_storage
			is_not_empty: subset /= Current
			given_element: given_element ≍ m
			subset: subset = s -- TODO: Use set equality instead.
		end

feature -- Primitive

	given_element: like given_element_anchor
			-- An arbitrary element in current set
		require
			is_not_empty: subset /= Current
		do
			check
				attached_given_element_storage: attached given_element_storage as ges -- not `is_empty'
			then
				Result := ges.item
			end
		ensure then
			attached_stored_any: attached given_element_storage as ges -- not `is_empty'
			definition: Result ~ ges.item
		end

	subset: like subset_anchor
			-- Set of all elements in current set but, possibly, `given_element'
		attribute
			Result := Current
		end

feature -- Membership

	has alias "∋" (m: NATURAL_NUMBER): BOOLEAN
			-- <Precursor>
		do
			if subset /= Current then -- Current set is not empty, so it is an "extended" set.
				Result := m ≍ given_element or subset ∋ m
			end
		end

feature -- Construction

	set_extended (m: NATURAL_NUMBER; eq: EQUALITY [NATURAL_NUMBER]): like set_superset_anchor
			-- <Precursor>
		do
			create Result.make_extended (m, eq, Current)
		ensure then
			equality: Result.eq = eq
			is_not_empty: Result.subset /= Result
			given_element: eq (Result.given_element, m)
			subset: Result.subset = Current -- TODO: Use set equality instead.
		end

	extended alias "&" (m: NATURAL_NUMBER): like superset_anchor
			-- <Precursor>
		do
			create Result.make_extended (m, Current)
		ensure then
			is_not_empty: Result.subset /= Result
			given_element: Result.given_element ≍ m
			subset: Result.subset = Current -- TODO: Use set equality instead.
		end

	prunned alias "/" (m: NATURAL_NUMBER): like subset_anchor
			-- <Precursor>
		do
			if subset = Current then
				Result := Current
			else -- Current set is not empty, so it is an "extended" set.
				if m ≍ given_element then
					Result := subset / m
				else
					Result := (subset / m) & given_element
				end
			end
		ensure then
			when_empty: subset = Current ⇒ Result = Current -- TODO: Use set equality instead.
--			when_found: attached eq and then eq (a, given_element) ⇒ Result ≍ (subset / a)
--			when_not_found: attached eq and then not eq (a, given_element) ⇒ Result ≍ (subset / a) & given_element
		end

feature -- Access

	n,
	natural_numbers: EFFECTIVE_NATURAL_NUMBERS
			-- Set of all natural numbers, i.e. the set ℕ
		once
			create Result
		ensure then
			class
		end

feature -- Quality

	is_universe: detachable BOOLEAN_REF
			-- Is current set a universe, i.e., does it have every instance of {NATURAL_NUMBER}?
			--| Detachable because it is not always knowable whether a set is a universe of not
		do
				-- TODO: Can it be made attached?
		end

feature -- Output

	out: STRING
			-- <Precursor>
		local
			s: EFFECTIVE_NATURAL_SET
			s_length: FUNCTION [EFFECTIVE_NATURAL_SET, INTEGER]
		do
			s_length := agent (ia_s: EFFECTIVE_NATURAL_SET): INTEGER
					local
						il_s: EFFECTIVE_NATURAL_SET
					do
						from
							il_s := ia_s
						until
							il_s = il_s.subset
						loop
							Result := Result + 1
							il_s := il_s.subset
						end
					end

			Result := "}"
			if subset /= Current then
				from
					Result.prepend (given_element.out)
					s := subset
				invariant
					building_up: s.subset /= s ⇒ s.out.substring (1, s.out.count - 1) + "," + Result ~
							subset.out.substring (1, subset.out.count - 1) + "," + given_element.out + "}"
					finished: s.subset = s ⇒ "{" + Result ~
							if subset.subset = subset then
								"{" + given_element.out + "}"
							else
								subset.out.substring (1, subset.out.count - 1) + "," + given_element.out + "}"
							end
				until
					s.subset = s
				loop
					Result.prepend_character (',')
					Result.prepend (s.given_element.out)
					s := s.subset
				variant
					s_length: s_length (s)
				end
			end
			Result.prepend_character ('{')
		ensure then
			empty: subset = Current ⇒ Result ~ "{}"
			singleton: subset /= Current and subset.subset = subset ⇒ Result ~ "{" + given_element.out + "}"
			otherwise: subset /= Current and subset.subset /= subset ⇒ Result ~ subset.out.substring (1, subset.out.count - 1) + "," + given_element.out + "}"
		end

feature -- Status report

	debug_output: READABLE_STRING_GENERAL
			-- <Precursor>
		do
			Result := {UTF_CONVERTER}.utf_8_string_8_to_string_32 (out)
		ensure then
			definition: Result ~ {UTF_CONVERTER}.utf_8_string_8_to_string_32 (out)
		end

feature -- Quantifier

	there_exists alias "|∃" (p: PREDICATE [NATURAL_NUMBER]): detachable BOOLEAN_REF
			-- <Precursor>
		do
			if subset = Current then
				Result := False
			elseif p (given_element) then
				Result := True
			else
				Result := subset |∃ p
			end
		ensure then
			when_empty: subset = Current ⇒ Result = False
			when_found: subset /= Current and then p (given_element) ⇒ Result = True
			when_not_found: subset /= Current and then not p (given_element) ⇒ Result = subset |∃ p
		end

	for_all alias "|∀" (p: PREDICATE [NATURAL_NUMBER]): detachable BOOLEAN_REF
			-- <Precursor>
		do
			if subset = Current then
				Result := True
			elseif subset |∀ p = True then
				Result := p (given_element)
			end
		ensure then
			when_empty: subset = Current ⇒ Result = True
			when_failed: subset /= Current and then not p (given_element) ⇒ Result = False
			when_still_checking: subset /= Current and then p (given_element) ⇒ Result = subset |∀ p
		end

feature -- Conversion

	as_integer_set: EFFECTIVE_INTEGER_SET
			-- <Precursor>
		local
			s: like subset
			before_s: FUNCTION [EFFECTIVE_NATURAL_SET, EFFECTIVE_NATURAL_SET]
			s_length: FUNCTION [EFFECTIVE_NATURAL_SET, INTEGER]
		do
			before_s := agent (ia_s: EFFECTIVE_NATURAL_SET): EFFECTIVE_NATURAL_SET
					local
						il_s: EFFECTIVE_NATURAL_SET
					do
						from
							create Result
							il_s := Current
						until
							il_s = ia_s
						loop
							Result := Result & il_s.given_element
							il_s := il_s.subset
						end
					end

			s_length := agent (ia_s: EFFECTIVE_NATURAL_SET): INTEGER
					local
						il_s: EFFECTIVE_NATURAL_SET
					do
						from
							il_s := ia_s
						until
							il_s = il_s.subset
						loop
							Result := Result + 1
							il_s := il_s.subset
						end
					end

			from
				create Result
				s := Current
			invariant
				everything: before_s (s) |∀ agent natural_number_is_in_integer_set (?, Result) = True
				nothing_else: Result |∀ agent integer_number_is_in_natural_set (?, before_s (s)) = True
			until
				s = s.subset
			loop
				Result := Result & s.given_element
				s := s.subset
			variant
				s_length: s_length (s)
			end
		end

feature -- Anchor

	given_element_anchor: EFFECTIVE_NATURAL_NUMBER
			-- Anchor for objects like `given_element'
		require
			is_not_empty: subset /= Current
		do
			Result := given_element
		end

	set_superset_anchor: EFFECTIVE_SET [NATURAL_NUMBER]
			-- Anchor for supersets of current set
		once
			create Result
		ensure then
			class
		end

	subset_anchor,
	superset_anchor: EFFECTIVE_NATURAL_SET
			-- <Precursor>
		do
			Result := Current
		end

	universe_anchor: EFFECTIVE_NATURAL_NUMBERS
			-- <Precursor>
		do
			Result := n
		end

feature {NONE} -- Implementation

	given_element_storage: detachable CELL [like given_element_anchor]
			-- Storage for `given_element'
		note
			option: stable
		attribute
		end

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"

end
