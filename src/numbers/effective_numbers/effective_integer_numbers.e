note
	description: "Minimal implementation of {INTEGER_NUMBERS}"
	author: "Rosivaldo F Alves"
	date: "$Date$"
	revision: "$Revision$"

class
	EFFECTIVE_INTEGER_NUMBERS

inherit
	INTEGER_NUMBERS

feature -- Construction

	prunned alias "/" (i: INTEGER_NUMBER): EFFECTIVE_COMPLEMENT_SET [INTEGER_NUMBER]
			-- <Precursor>
		local
			s: EFFECTIVE_INTEGER_SET
		do
			create s
			create Result.make (s & i)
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
					Current |∃ agent (ia_p: PREDICATE [INTEGER_NUMBER]; ia_m, ia_n: EFFECTIVE_INTEGER_NUMBER): BOOLEAN
						do
							Result := ia_n < ia_m and ia_p (ia_n)
						end (p, i, ?)
					)
				maybe_now: Result = p (i)
			until
				Result or i ≍ {EFFECTIVE_INTEGER_NUMBER}.Max_value
			loop
				i := i + {EFFECTIVE_INTEGER_NUMBER}.One
				Result := p (i)
			variant
				i: ({EFFECTIVE_INTEGER_NUMBER}.Max_value - i).value.as_integer_32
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
