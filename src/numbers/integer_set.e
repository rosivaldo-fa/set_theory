note
	description: "Set of integer numbers, i.e. a subset of ℤ."
	author: "Rosivaldo F Alves"
	date: "$Date$"
	revision: "$Revision$"

deferred class
	INTEGER_SET

inherit
	SET [INTEGER_NUMBER]
		rename
			u as z,
			universe as integer_numbers,
			extended as set_extended,
			superset_anchor as set_superset_anchor
		end

feature -- Construction

	extended alias "&" (i: INTEGER_NUMBER): like superset_anchor
			-- Current integer set extended with `i', whose equality with any other element is defined by {INTEGER_NUMBER}.equals
		deferred
		ensure
			has_m: Result ∋ i
			by_existence: attached (Result |∃ agent i.equals) as exists ⇒ exists = True
		end

feature -- Anchor

	superset_anchor: INTEGER_SET
			-- Anchor for supersets of current integer set
		deferred
		end

	universe_anchor: INTEGER_NUMBERS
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
