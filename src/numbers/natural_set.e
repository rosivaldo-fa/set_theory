note
	description: "Set of natural numbers, i.e. a subset of ℕ."
	author: "Rosivaldo F Alves"
	date: "$Date$"
	revision: "$Revision$"

deferred class
	NATURAL_SET

inherit
	SET [NATURAL_NUMBER]
		rename
			u as n,
			universe as natural_numbers,
			extended as set_extended,
			superset_anchor as set_superset_anchor
		end

feature -- Construction

	extended alias "&" (m: NATURAL_NUMBER): like superset_anchor
			-- Current natural set extended with `m', whose equality with any other element is defined by {NATURAL_NUMBER}.equals
		deferred
		ensure
			has_m: Result ∋ m
			by_existence: attached (Result |∃ agent m.equals) as exists ⇒ exists = True
		end

feature -- Conversion

	as_integer_set: INTEGER_SET
			-- Current natural set converted to an integer set
		deferred
		ensure
			everything: Current |∀ agent natural_number_is_in_integer_set (?, Result) = True
			nothing_else: Result |∀ agent integer_number_is_in_natural_set (?, Current) = True
		end

	natural_number_is_in_integer_set (m: NATURAL_NUMBER; i_s: SET [INTEGER_NUMBER]): BOOLEAN
			-- Is `m' an element of `i_s'?
		do
			Result := i_s ∋ m
		ensure
			class
			definition: Result = i_s ∋ m
		end

	integer_number_is_in_natural_set (i: INTEGER_NUMBER; ns: SET [NATURAL_NUMBER]): BOOLEAN
			-- Is `i' an element of `ns'?
		do
			Result := i.is_natural and then i.to_natural_number ∈ ns
		ensure
			class
			definition: Result = (i.is_natural and then i.to_natural_number ∈ ns)
		end

feature -- Anchor

	superset_anchor: NATURAL_SET
			-- Anchor for supersets of current natural set
		deferred
		end

	universe_anchor: NATURAL_NUMBERS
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
