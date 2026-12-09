note
	description: "Set of all integer numbers, i.e. the set ℤ."
	author: "Rosivaldo F Alves"
	date: "$Date$"
	revision: "$Revision$"

deferred class
	INTEGER_NUMBERS

inherit
	INTEGER_SET
		rename
			set_superset_anchor as universe_anchor,
			superset_anchor as universe_anchor
		undefine
			does_not_have,
			Is_universe
		end

	UNIVERSE [INTEGER_NUMBER]
		rename
			extended as set_extended,
			u as z,
			universe as integer_numbers
		end

feature -- Construction

	extended alias "&" (i: INTEGER_NUMBER): like Current
			-- Current universe itself
		do
			Result := Current
		end

	prunned alias "/" (i: INTEGER_NUMBER): COMPLEMENT_SET [INTEGER_NUMBER]
			-- Set with every integer number but `i`
		deferred
		end

feature -- Anchor

	universe_anchor: like Current
			-- Anchor for the universe of integer numbers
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
