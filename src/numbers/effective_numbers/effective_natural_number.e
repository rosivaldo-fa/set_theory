note
	description: "Implementation of {NATURAL_NUMBER}"
	author: "Rosivaldo F Alves"
	date: "$Date$"
	revision: "$Revision$"

expanded class
	EFFECTIVE_NATURAL_NUMBER

inherit
	NATURAL_NUMBER
		redefine
			default_create,
			is_integer,
			is_natural,
			out,
			rational_min,
			rational_max,
			integer_three_way_comparison,
			integer_min,
			integer_max,
			three_way_comparison,
			min,
			max,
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
	make ({NATURAL}),
	make_from_reference ({NATURAL_NUMBER}),
	as_integer_number: {EFFECTIVE_INTEGER_NUMBER},
	as_rational_number: {EFFECTIVE_RATIONAL_NUMBER}

feature {NONE} -- Initialization

	default_create
			-- Create a natural number with value = 0
		do
			stored_value := 0
		ensure then
			value: value = 0
		end

	make (v: like value)
			-- Create a natural number out of value `v'.
		do
			stored_value := v.as_natural_8 & Stored_value_mask
		ensure
			value: value = adjusted_value (v)
		end

	make_from_reference (n: NATURAL_NUMBER)
			-- Create a natural number with value `n'.`value'.
		do
			make (n.value)
		ensure
			value: value = adjusted_value (n.value)
		end

feature -- Primitive

	integer_value: like native_integer_anchor
			-- <Precursor>
		do
			Result := stored_value
		end

	value: like native_natural_anchor
			-- <Precursor>
		do
			Result := stored_value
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
			create Result.make (1)
		ensure then
			class
		end

	Integer_min_value: EFFECTIVE_INTEGER_NUMBER
			-- Minimum integer value representable by this implementation of natural numbers
		require else
			Min_value_exists: True
		once
			Result := {EFFECTIVE_INTEGER_NUMBER}.Min_value
		ensure then
			class
			definition: Result ≍ {EFFECTIVE_INTEGER_NUMBER}.Min_value
		end

	Integer_max_value: EFFECTIVE_INTEGER_NUMBER
			-- Maximum integer value representable by this implementation of natural numbers
		require else
			Max_value_exists: True
		once
			Result := {EFFECTIVE_INTEGER_NUMBER}.Max_value
		ensure then
			class
			definition: Result.value = {EFFECTIVE_INTEGER_NUMBER}.Max_value
		end

	Max_value: EFFECTIVE_NATURAL_NUMBER
			-- Maximum value representable by this implementation of natural numbers
			--| NOTICE: Every natural number must be an integer number, hence the need for the quotient {like stored_value}.Max_value // 2.
		once
			Result := {like stored_value}.Max_value.as_natural_32 // 2
		ensure then
			class
			definition: Result.value = {like stored_value}.Max_value // 2
		end

feature -- Quality

	is_integer: BOOLEAN = True
			-- <Precursor>

	is_natural: BOOLEAN = True
			-- <Precursor>

	Integer_min_value_exists: BOOLEAN = True
			-- <Precursor>

	Integer_max_value_exists: BOOLEAN = True
			-- <Precursor>

feature -- Output

	out: STRING
			-- <Precursor>
		do
			Result := stored_value.out
		ensure then
			definition: Result ~ stored_value.out
		end

feature -- Status report

	debug_output: READABLE_STRING_GENERAL
			-- <Precursor>
		do
			Result := stored_value.out
		ensure then
			definition: Result ~ stored_value.out
		end

feature -- Comparison

	rational_three_way_comparison (pq: RATIONAL_NUMBER): like integer_anchor
			-- <Precursor>
		do
			if rational_is_less (pq) then
				Result := - one
			elseif pq < Current then
				Result := one
			else
				Result := zero
			end
		end

	rational_min (pq: RATIONAL_NUMBER): like rational_anchor
			-- <Precursor>
		do
			Result := as_rational_number ∧ pq
		end

	rational_max (pq: RATIONAL_NUMBER): like rational_anchor
			-- <Precursor>
		do
			Result := as_rational_number ∨ pq
		end

	integer_three_way_comparison (i: INTEGER_NUMBER): like integer_anchor
			-- <Precursor>
		do
			create Result.make (integer_value ⋚ i.value)
		end

	integer_min (i: INTEGER_NUMBER): like integer_anchor
			-- <Precursor>
		do
			create Result.make (stored_value ∧ i.value)
		end

	integer_max (i: INTEGER_NUMBER): like integer_anchor
			-- <Precursor>
		do
			create Result.make (stored_value ∨ i.value)
		end

	three_way_comparison alias "⋚" (n: NATURAL_NUMBER): like integer_anchor
			-- <Precursor>
		do
			create Result.make (value ⋚ n.value)
		end

	min alias "∧" (n: NATURAL_NUMBER): like natural_anchor
			-- <Precursor>
		do
			create Result.make (stored_value ∧ n.value)
		end

	max alias "∨" (n: NATURAL_NUMBER): like natural_anchor
			-- <Precursor>
		do
			create Result.make (stored_value ∨ n.value)
		end

feature -- Operation

	integer_plus (i: INTEGER_NUMBER): like integer_anchor
			-- <Precursor>
		do
			create Result.make (stored_value + i.value)
		end

	integer_minus (i: INTEGER_NUMBER): like integer_anchor
			-- <Precursor>
		do
			create Result.make (stored_value - i.value)
		end

	integer_product (i: INTEGER_NUMBER): like integer_anchor
			-- <Precursor>
		do
			create Result.make (stored_value * i.value)
		end

	integer_quotient (i: INTEGER_NUMBER): like integer_anchor
			-- <Precursor>
		do
			check
				good_divisor: i.value /= 0 -- good_divisor precondition
			end
			create Result.make (stored_value // i.value)
		end

	integer_remainder (i: INTEGER_NUMBER): like integer_anchor
			-- <Precursor>
		do
			check
				good_divisor: i.value /= 0 -- good_divisor precondition
			end
			create Result.make (stored_value \\ i.value)
		end

	plus alias "+" (n: NATURAL_NUMBER): like natural_anchor
			-- <Precursor>
		do
			create Result.make (stored_value + n.value)
		end

	minus alias "-" alias "−" (n: NATURAL_NUMBER): like natural_anchor
			-- <Precursor>
		do
			create Result.make (stored_value - n.value)
		end

	opposite alias "-" alias "−": like integer_anchor
			-- <Precursor>
		do
			create Result.make (- integer_value)
		end

	product alias "*" alias "×" alias "⋅" (n: NATURAL_NUMBER): like natural_anchor
			-- <Precursor>
		do
			create Result.make (stored_value * n.value)
		end

	quotient alias "/" alias "÷" (i: INTEGER_NUMBER): like rational_anchor
			-- <Precursor>
		do
			create Result.make (Current, i)
		end

	natural_quotient alias "//" (n: NATURAL_NUMBER): like natural_anchor
			-- <Precursor>
		do
			check
--					good_divisor: stored_value.to_natural_32.divisible (n.value) -- n.value /= 0 ⇐ divisible (n) -- TODO: Segmentation violation.
				good_divisor: n.value /= 0
			end
			create Result.make (stored_value // n.value)
		end

	natural_remainder alias "\\" (n: NATURAL_NUMBER): like natural_anchor
			-- <Precursor>
		do
			check
--					good_divisor: stored_value.to_natural_32.divisible (n.value) -- n.value /= 0 ⇐ divisible (n) -- TODO: Segmentation violation.
				good_divisor: n.value /= 0
			end
			create Result.make (stored_value \\ n.value)
		end

feature -- Conversion

	as_rational_number: like Rational_anchor
			-- Current natural number represented as a rational number
		do
			create Result.make (Current, One)
		ensure
			numerator: Result.p ≍ Current
			denominator: Result.q ≍ One
		end

	as_integer_number: like Integer_anchor
			-- Current natural number represented as an integer number
		do
			create Result.make (stored_value)
		ensure
			value: Result.value = value.as_integer_32
		end

feature -- Factory

	converted_integer (i: INTEGER_NUMBER): like integer_anchor
			-- <Precursor>
		do
			Result := {EFFECTIVE_RATIONAL_NUMBER}.converted_integer (i)
		ensure then
			class
		end

feature -- Implementation

	integer_adjusted_value (v: like integer_value): like integer_value
			-- <Precursor>
		do
			Result := {EFFECTIVE_INTEGER_NUMBER}.adjusted_value (v)
		ensure then
			class
			definition: Result = {EFFECTIVE_INTEGER_NUMBER}.adjusted_value (v)
		end

	adjusted_value (v: like value): like value
			-- <Precursor>
		do
			Result := v & Stored_value_mask
		ensure then
			class
			definition: Result = v & Stored_value_mask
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
		do
		ensure then
			class
		end

	natural_anchor: EFFECTIVE_NATURAL_NUMBER
			-- <Precursor>
		do
		ensure then
			class
		end

	native_integer_anchor: INTEGER
			-- <Precursor>
		do
		ensure then
			class
		end

	native_natural_anchor: NATURAL
			-- <Precursor>
		do
		ensure then
			class
		end

feature {NONE} -- Implementation

	stored_value: NATURAL_8
		-- Bit pattern of the `value' of current natural number

	stored_value_mask: like stored_value = 0b0111_1111
			-- Binary mask for the (stored) value of a natural number

invariant
	Max_value: Current ≤ Max_value

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"

end
