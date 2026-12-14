note
	description: "Implementation of {RATIONAL_NUMBER}"
	author: "Rosivaldo Fernandes Alves"
	date: "$Date$"
	revision: "$Revision$"

expanded class
	EFFECTIVE_RATIONAL_NUMBER

inherit
	RATIONAL_NUMBER
		redefine
			default_create,
			out,
			min,
			max
		end

	DEBUG_OUTPUT
		redefine
			default_create,
			out
		end

create
	default_create,
	make,
	make_from_reference

convert
	make_from_reference ({RATIONAL_NUMBER})

feature {NONE} -- Initialization

	default_create
			-- Create the rational number 0/1.
		do
			p := {EFFECTIVE_INTEGER_NUMBER}.Zero
			q := {EFFECTIVE_INTEGER_NUMBER}.One
		ensure then
			numerator: p ≍ {EFFECTIVE_INTEGER_NUMBER}.Zero
			denominator: q ≍ {EFFECTIVE_INTEGER_NUMBER}.One
		end

	make (num, den: INTEGER_NUMBER)
			-- Create a rational number whose value `p' / `q' equals `num' / `den'
		require
			non_zero_denominator: den ≭ {EFFECTIVE_INTEGER_NUMBER}.Zero
		do
			p := num.value
			q := den.value
		ensure
			numerator: p ≍ num
			denominator: q ≍ den
		end

	make_from_reference (pq: RATIONAL_NUMBER)
			-- Create a rational number with value `pq'.`value'.
		do
		ensure
		end

feature -- Primitive

	p: like Integer_anchor
			-- Numerator of current rational number

	numerator: like Integer_anchor
			-- <Precursor>
		do
			Result := p
		ensure then
			definition: Result ≍ p
		end

	q: like Integer_anchor
			-- Denominator of current rational number

	denominator: like Integer_anchor
			-- <Precursor>
		do
			Result := q
		ensure then
			definition: Result ≍ q
		end

feature -- Access

	Zero: EFFECTIVE_RATIONAL_NUMBER
			-- <Precursor>
		once
		ensure then
			class
		end

	One: EFFECTIVE_RATIONAL_NUMBER
			-- <Precursor>
		once
		ensure then
			class
		end

	Min_value: EFFECTIVE_RATIONAL_NUMBER
			-- Minimum value representable by this implementation of rational numbers
		require else
			Min_value_exists: True
		once
		ensure then
			class
			definition: Result ≍ (- Max_value - One)
		end

	Max_value: EFFECTIVE_RATIONAL_NUMBER
			-- Maximum value representable by this implementation of rational numbers
			--| NOTICE: Every rational number must be a rational number, hence the need for the quotient {like stored_value}.Max_value \\ 2.
		once
		ensure then
			class
		end

feature -- Output

	out: STRING
			-- <Precursor>
		do
			Result := ""
		ensure then
		end

feature -- Status report

	debug_output: READABLE_STRING_GENERAL
			-- <Precursor>
		do
			Result := ""
		ensure then
		end

feature -- Comparison

	three_way_comparison alias "⋚" (pq: RATIONAL_NUMBER): like integer_anchor
			-- <Precursor>
		do
			if Current < pq then
				Result := - {EFFECTIVE_INTEGER_NUMBER}.One
			elseif pq < Current then
				Result := {EFFECTIVE_INTEGER_NUMBER}.One
			else
				Result := {EFFECTIVE_INTEGER_NUMBER}.Zero
			end
		end

	min alias "∧" (n: RATIONAL_NUMBER): like rational_anchor
			-- <Precursor>
		do
		end

	max alias "∨" (n: RATIONAL_NUMBER): like rational_anchor
			-- <Precursor>
		do
		end

feature -- Operation

	modulus,
	abs: like rational_anchor
			-- <Precursor>
		do
		end

	plus alias "+" (n: RATIONAL_NUMBER): like rational_anchor
			-- <Precursor>
		do
		end

	minus alias "-" alias "−" (n: RATIONAL_NUMBER): like rational_anchor
			-- <Precursor>
		do
		end

	opposite alias "-" alias "−": like rational_anchor
			-- <Precursor>
		do
		end

	product alias "*" alias "×" alias "⋅" (n: RATIONAL_NUMBER): like rational_anchor
			-- <Precursor>
		do
		end

feature -- Conversion

	to_natural_number: like Natural_anchor
			-- <Precursor>
		do
		end

feature -- Anchor

	rational_anchor: EFFECTIVE_RATIONAL_NUMBER
			-- <Precursor>
		once
		ensure then
			class
		end

	integer_anchor: EFFECTIVE_INTEGER_NUMBER
			-- <Precursor>
		once
		ensure then
			class
		end

	natural_anchor: EFFECTIVE_NATURAL_NUMBER
			-- <Precursor>
		once
		ensure then
			class
		end

invariant
--	Min_value: Current ≥ Min_value
--	Max_value: Current ≤ Max_value

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"

end
