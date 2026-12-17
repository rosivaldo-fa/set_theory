note
	description: "[
						Implementation of {RATIONAL_NUMBER}.
			
						Notice that, as stated at {RATIONAL_NUMBER} description, that specification (and this implementation)) does not try to offer a high-grade
						numeric class. Its intent is just to introduce examples of how several numeric types and sets may receive a set-theoretic treatment.
			
						Ideally, {RATIONAL_NUMBER} could inherit from {HOMOGENEOUS_ORDERED_PAIR [INTEGER_NUMBER, ...]}. However, for the sake of regularity,
						in such a case {COMPLEX_NUMBER} should inherit from {HOMOGENEOUS_ORDERED_PAIR [REAL_NUMBER, ...]}. But then {RATIONAL_NUMBER} would
						inherit twice from {HOMOGENEOUS_ORDERED_PAIR}, and such a double inheritance would be valid only if both {HOMOGENEOUS_ORDERED_PAIR}
						ancestors had the same actual generic parameters, which would not be the case. Such a mess does not occur here, since
						{EFFECTIVE_COMPLEX_NUMBER} is not an ancestor of {EFFECTIVE_RATIONAL_NUMBER}, and each one of these classes can inherit from the
						appropriate derivation of {HOMOGENEOUS_ORDERED_PAIR}.
						Inheriting from {EFFECTIVE_HOMOGENEOUS_ORDERED_PAIR} is not possible because the (renamed) fields `p' and `q' would change their
						expansion status, which is a forbidden construct. The same observations apply to the hypothesis of inheriting from
						{COMPOSABLE_ORDERED_PAIR} and {EFFECTIVE_COMPOSABLE_ORDERED_PAIR}.
		]"
	author: "Rosivaldo Fernandes Alves"
	date: "$Date$"
	revision: "$Revision$"

expanded class
	EFFECTIVE_RATIONAL_NUMBER

inherit
	RATIONAL_NUMBER
		rename
			p as numerator,
			q as denominator
		redefine
			default_create,
			out,
			min,
			max,
			multipliable,
			modulus,
			abs,
			converted_integer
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
			-- Create a rational number whose value `p'/`q' equals `num'/`den'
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
			-- Create the rational number `p'/`q'
		do
			check
				non_zero_denominator: pq.q ≭ {EFFECTIVE_INTEGER_NUMBER}.zero -- {RATIONAL_NUMBER} invariant
			end
			make (pq.p, pq.q)
		ensure
			numerator: p ≍ pq.p
			denominator: q ≍ pq.q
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

	Zero: EFFECTIVE_NATURAL_NUMBER
			-- <Precursor>
		once
		ensure then
			class
		end

	One: EFFECTIVE_NATURAL_NUMBER
			-- <Precursor>
		once
			Result := {NATURAL} 1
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
			Result := p.out
			Result.append_character ('/')
			check
				argument_not_void: q.out /= Void -- {EFFECTIVE_INTEGER_NUMBER}.out definition
			end
			Result.append (q.out)
		ensure then
			definition: Result ~ p.out + "/" + q.out
		end

feature -- Status report

	debug_output: READABLE_STRING_GENERAL
			-- <Precursor>
		do
			Result := out
		ensure then
			Result ~ out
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

	min alias "∧" (pq: RATIONAL_NUMBER): like rational_anchor
			-- <Precursor>
		do
			if Current ≤ pq then
				Result := Current
			else
				Result := pq
			end
		end

	max alias "∨" (pq: RATIONAL_NUMBER): like rational_anchor
			-- <Precursor>
		do
			if Current ≥ pq then
				Result := Current
			else
				Result := pq
			end
		end

feature -- Relationship

	multipliable (pq: RATIONAL_NUMBER): BOOLEAN
			-- <Precursor>
			--| NOTICE: This refinement assumes that a product overflow that occasionly unequals zero will *consistently* produce a non-zero result.
		local
			l_gcd1, l_gcd2: like gcd
		do
			l_gcd1 := gcd (pq.p, q)
			l_gcd2 := gcd (p, pq.q)
			check
				good_divisor1: q.divisible (l_gcd1) -- l_gcd1 /= 0 ⇐ q /= 0
				good_divisor2: pq.q.divisible (l_gcd2) -- l_gcd2 /= 0 ⇐ pq.q /= 0
			end
			Result := (q // l_gcd1) ⋅ (pq.q // l_gcd2) ≭ Zero
		ensure then
			gcd1: attached gcd (pq.p, q) as gcd1
			gcd2: attached gcd (p, pq.q) as gcd2
			good_divisor1: q.divisible (gcd1)
			good_divisor2: pq.q.divisible (gcd2)
			definition: Result = (q // gcd1) ⋅ (pq.q // gcd2) ≭ Zero
		end

feature -- Operation

	modulus,
	abs: like rational_anchor
			-- <Precursor>
		do
			if p.sign ⋅ q.sign ≥ q.Zero then
				Result := Current
			elseif p ≍ {EFFECTIVE_INTEGER_NUMBER}.Min_value then
				if q ≍ {EFFECTIVE_INTEGER_NUMBER}.Min_value then
						-- Current = One
					Result := Current
				else
					check
						good_divisor: p.divisible (- q) -- Class invariant: q /= 0
					end
					Result := p / - q
				end
			elseif q ≍ {EFFECTIVE_INTEGER_NUMBER}.Min_value then
				check
					good_divisor: (- p).divisible (q) -- q ≍ {INTEGER_NUMBER}.Min_value /= 0
				end
				Result := - p / q
			else
				check
					good_divisor: (- p).divisible (q) -- Class invariant: q /= 0
				end
				Result := - p / q
			end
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

			if q > q.Zero then
				if p ≭ {EFFECTIVE_INTEGER_NUMBER}.Min_value then
					check
						(- p).sign ≍ - p.sign
						minus_p_divisible_q: (- p).divisible (q) -- q > 0
					end
					create Result.make (- p, q)
				else
					check
						(- q).sign ≍ - q.sign -- q ≭ {INTEGER_NUMBER}.Min_value ⇐ q > 0
						p_divisible_minus_q: p.divisible (- q) -- - q < 0 ⇐ q > 0
					end
					create Result.make (p, - q)
				end
			else
				if p ≭ {EFFECTIVE_INTEGER_NUMBER}.Min_value then
					check
						(- p).sign ≍ - p.sign
						minus_p_divisible_q: (- p).divisible (q) -- Class invariant: q /= 0
					end
					create Result.make (- p, q)
				elseif q ≭ {EFFECTIVE_INTEGER_NUMBER}.Min_value then

					check
						(- q).sign ≍ - q.sign
						p_divisible_minus_q: p.divisible (- q) -- - q /= 0 ⇐ Class invariant: q /= 0
					end
					create Result.make (p, - q)
				else
						-- p / q = {EFFECTIVE_INTEGER_NUMBER}.Min_value / {EFFECTIVE_INTEGER_NUMBER}.Min_value
					create Result.make (- p.One, q.One)
				end
			end
		end

	product alias "*" alias "×" alias "⋅" (n: RATIONAL_NUMBER): like rational_anchor
			-- <Precursor>
		do
		end

feature -- Conversion

	converted_integer (i: INTEGER_NUMBER): like integer_anchor
			-- <Precursor>
		do
			if attached {like integer_anchor} i as exp_i then
				Result := exp_i
			else
				Result := i.value
			end
		ensure then
			class
		end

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

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"

end
