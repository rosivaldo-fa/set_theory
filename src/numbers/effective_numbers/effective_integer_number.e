note
	description: "Implementation of {INTEGER_NUMBER}"
	author: "Rosivaldo Fernandes Alves"
	date: "$Date$"
	revision: "$Revision$"

expanded class
	EFFECTIVE_INTEGER_NUMBER

inherit
	INTEGER_NUMBER
		redefine
			default_create,
			is_integer,
			out,
			rational_min,
			rational_max,
			three_way_comparison,
			min,
			max,
			rational_modulus,
			rational_abs,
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
	make ({INTEGER}),
	make_from_reference ({INTEGER_NUMBER})

feature {NONE} -- Initialization

	default_create
			-- Create an integer number with value = 0
		do
			stored_value := 0
		ensure then
			value: value = 0
		end

	make (v: like value)
			-- Create an integer number out of value `v'.
		do
			stored_value := v.as_integer_8
		ensure
			value: value = adjusted_value (v)
		end

	make_from_reference (i: INTEGER_NUMBER)
			-- Create an integer number with value `i'.`value'.
		do
			make (i.value)
		ensure
			value: value = adjusted_value (i.value)
		end

feature -- Primitive

	value: like native_integer_anchor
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
			Result := {NATURAL} 1
		ensure then
			class
		end

	Min_value: EFFECTIVE_INTEGER_NUMBER
			-- Minimum value representable by this implementation of integer numbers
		require else
			Min_value_exists: True
		once
			Result := {like stored_value}.Min_value.as_integer_32
		ensure then
			class
			definition: Result ≍ (- Max_value - One)
		end

	Max_value: EFFECTIVE_INTEGER_NUMBER
			-- Maximum value representable by this implementation of integer numbers
			--| NOTICE: Every integer number must be an integer number, hence the need for the quotient {like stored_value}.Max_value // 2.
		once
			Result := {like stored_value}.Max_value.as_integer_32
		ensure then
			class
			definition: Result.value = {like stored_value}.Max_value // 2
		end

feature -- Quality

	is_integer: BOOLEAN = True

	min_value_exists: BOOLEAN = True
			-- <Precursor>

	max_value_exists: BOOLEAN = True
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

	rational_min (pq: RATIONAL_NUMBER): like rational_anchor
			-- <Precursor>
		do
			if pq ≥ Current then
			else
				Result := pq
			end
		end

	rational_max (pq: RATIONAL_NUMBER): like rational_anchor
			-- <Precursor>
		do
			if pq ≤ Current then
			else
				Result := pq
			end
		end

	rational_three_way_comparison (pq: RATIONAL_NUMBER): like integer_anchor
			-- <Precursor>
		do
			if pq > Current then
				Result := - one
			elseif pq < Current then
				Result := one
			else
				Result := zero
			end
		end

	three_way_comparison alias "⋚" (i: INTEGER_NUMBER): like Integer_anchor
			-- <Precursor>
		do
			if Current < i then
				Result := - One
			elseif i < Current then
				Result := One
			else
				Result := Zero
			end
		end

	min alias "∧" (i: INTEGER_NUMBER): like integer_anchor
			-- <Precursor>
		do
			create Result.make (stored_value ∧ i.value)
		end

	max alias "∨" (i: INTEGER_NUMBER): like integer_anchor
			-- <Precursor>
		do
			create Result.make (stored_value ∨ i.value)
		end

feature -- Operation

	rational_modulus,
	rational_abs: like rational_anchor
			-- <Precursor>
		do
--			TODO: Result := as_rational_number.abs
			create Result.make (Current, One)
			Result := Result.abs
		end

	rational_plus (pq: RATIONAL_NUMBER): like rational_anchor
			-- <Precursor>
		do
		end

	rational_minus (pq: RATIONAL_NUMBER): like rational_anchor
			-- <Precursor>
		do
		end

	rational_opposite: like rational_anchor
			-- <Precursor>
		do
		end

	rational_product (pq: RATIONAL_NUMBER): like rational_anchor
			-- <Precursor>
		do
		end

	modulus,
	abs: like integer_anchor
			-- <Precursor>
		do
			create Result.make (stored_value.abs)
		end

	plus alias "+" (i: INTEGER_NUMBER): like integer_anchor
			-- <Precursor>
		do
			create Result.make (stored_value + i.value)
		end

	minus alias "-" alias "−" (i: INTEGER_NUMBER): like integer_anchor
			-- <Precursor>
		do
			create Result.make (stored_value - i.value)
		end

	opposite alias "-" alias "−": like integer_anchor
			-- <Precursor>
		do
			create Result.make (- stored_value)
		end

	product alias "*" alias "×" alias "⋅" (i: INTEGER_NUMBER): like integer_anchor
			-- <Precursor>
		do
			create Result.make (stored_value * i.value)
		end

	quotient alias "/" alias "÷" (i: INTEGER_NUMBER): like rational_anchor
			-- <Precursor>
		do
			create Result.make (Current, i)
		end

	integer_quotient alias "//" (i: INTEGER_NUMBER): like integer_anchor
			-- <Precursor>
		do
			check
--					good_divisor: stored_value.to_integer_32.divisible (i.value) -- i.value /= 0 ⇐ divisible (i) -- TODO: Segmentation violation.
				good_divisor: i.value /= 0
			end
			create Result.make (stored_value // i.value)
		end

	integer_remainder alias "\\" (i: INTEGER_NUMBER): like integer_anchor
			-- <Precursor>
		do
			check
--					good_divisor: stored_value.to_integer_32.divisible (i.value) -- i.value /= 0 ⇐ divisible (i) -- TODO: Segmentation violation.
				good_divisor: i.value /= 0
			end
			create Result.make (stored_value \\ i.value)
		end

feature -- Conversion

	converted_integer (i: INTEGER_NUMBER): like integer_anchor
			-- <Precursor>
		do
			Result := {EFFECTIVE_RATIONAL_NUMBER}.converted_integer (i)
		ensure then
			class
		end

	to_natural_number: like Natural_anchor
			-- <Precursor>
		do
			Result := value.as_natural_32 -- TODO: Make it more general.
		end

feature -- Implementation

	adjusted_value (v: like value): like value
			-- <Precursor>
		do
			Result := v.as_integer_8
		ensure then
			class
			definition: Result = v.as_integer_8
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

	native_integer_anchor: INTEGER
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

feature {NONE} -- Implementation

	stored_value: INTEGER_8;
			-- Bit pattern of the `value' of current integer number

invariant
	Min_value: Current ≥ Min_value
	Max_value: Current ≤ Max_value

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"

end
