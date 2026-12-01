note
	description: "Minimal implementation of {INTEGER_NUMBERS}"
	author: "Rosivaldo F Alves"
	date: "$Date$"
	revision: "$Revision$"

class
	EFFECTIVE_INTEGER_NUMBERS

inherit
	INTEGER_NUMBERS
		redefine
			out
		end

	DEBUG_OUTPUT
		redefine
			out
		end

feature -- Construction

	prunned alias "/" (i: INTEGER_NUMBER): EFFECTIVE_COMPLEMENT_SET [INTEGER_NUMBER]
			-- <Precursor>
		local
			s: EFFECTIVE_INTEGER_SET
		do
			create s
			create Result.make (s & i)
		end

feature -- Output

	out: STRING
			-- <Precursor>
		once
			Result := {UTF_CONVERTER}.string_32_to_utf_8_string_8 ("ℤ")
		ensure then
			class
		end

feature -- Status report

	debug_output: READABLE_STRING_GENERAL
			-- <Precursor>
		once
			Result := {UTF_CONVERTER}.utf_8_string_8_to_string_32 (out)
		ensure then
			class
			definition: Result ~ {UTF_CONVERTER}.utf_8_string_8_to_string_32 (out)
		end

feature -- Quantifier

	there_exists alias "|∃" (p: PREDICATE [INTEGER_NUMBER]): BOOLEAN
			-- Does `p' hold for some {INTEGER_NUMBER} within current universe?
		local
			i: EFFECTIVE_INTEGER_NUMBER
		do
			from
				i := {EFFECTIVE_INTEGER_NUMBER}.Min_value
				Result := p (i)
			invariant
				not_before: not (
					Current |∃ agent (ia_p: PREDICATE [INTEGER_NUMBER]; ia_i, ia_j: EFFECTIVE_INTEGER_NUMBER): BOOLEAN
						do
							Result := ia_j < ia_i and ia_p (ia_j)
						end (p, i, ?)
					)
				maybe_now: Result = p (i)
			until
				Result or i ≍ {EFFECTIVE_INTEGER_NUMBER}.Max_value
			loop
				i := i + {EFFECTIVE_INTEGER_NUMBER}.One
				Result := p (i)
			variant
				i: {EFFECTIVE_INTEGER_NUMBER}.Max_value.value - i.value
			end
		ensure then
			Min_value: p ({EFFECTIVE_INTEGER_NUMBER}.Min_value) ⇒ Result
			other: not p ({EFFECTIVE_INTEGER_NUMBER}.Min_value) ⇒ Result = (Current / {EFFECTIVE_INTEGER_NUMBER}.Min_value) |∃ p
		end

	for_all alias "|∀" (p: PREDICATE [INTEGER_NUMBER]): BOOLEAN
			-- Does `p' hold for every {INTEGER_NUMBER} within current universe?
			--| TODO: Fix it.
		local
			i: EFFECTIVE_INTEGER_NUMBER
		do
			from
				i := {EFFECTIVE_INTEGER_NUMBER}.Min_value
				Result := p (i)
			invariant
				not_before: not (
					Current |∃ agent (ia_p: PREDICATE [INTEGER_NUMBER]; ia_i, ia_j: EFFECTIVE_INTEGER_NUMBER): BOOLEAN
						do
							Result := ia_j < ia_i and ia_p (ia_j)
						end (p, i, ?)
					)
				maybe_now: Result = p (i)
			until
				Result or i ≍ {EFFECTIVE_INTEGER_NUMBER}.Max_value
			loop
				i := i + {EFFECTIVE_INTEGER_NUMBER}.One
				Result := p (i)
			variant
				i: {EFFECTIVE_INTEGER_NUMBER}.Max_value.value - i.value
			end
		ensure then
			Min_value: p ({EFFECTIVE_INTEGER_NUMBER}.Min_value) ⇒ Result
			other: not p ({EFFECTIVE_INTEGER_NUMBER}.Min_value) ⇒ Result = (Current / {EFFECTIVE_INTEGER_NUMBER}.Min_value) |∃ p
		end

feature -- Anchor

	subset_anchor: SET [INTEGER_NUMBER]
			-- <Precursor>
		do
			Result := Current
		end

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"

end
