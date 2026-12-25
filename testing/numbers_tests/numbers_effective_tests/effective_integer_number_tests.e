note
	description: "Test suite for {EFFECTIVE_INTEGER_NUMBER}"
	author: "Rosivaldo F Alves"
	date: "$Date$"
	revision: "$Revision$"
	testing: "type/manual"

class
	EFFECTIVE_INTEGER_NUMBER_TESTS

inherit
	INTEGER_NUMBER_TESTS
		redefine
			test_all,
			test_value,
			test_is_in,
			test_is_not_in,
			test_sign,
			test_zero,
			test_one,
			test_is_natural,
			test_equals,
			test_unequals,
			test_is_less,
			test_is_less_equal,
			test_is_greater,
			test_is_greater_equal,
			test_three_way_comparison,
			test_min,
			test_max,
			test_divisible,
			test_divides,
			test_modulus,
			test_abs,
			test_plus,
			test_identity,
			test_minus,
			test_opposite,
			test_product,
			test_integer_quotient,
			test_integer_remainder,
			test_to_natural_number
		end

feature -- Access

	zero: EFFECTIVE_NATURAL_NUMBER
			-- <Precursor>
		once
		ensure then
			class
		end

	one: EFFECTIVE_NATURAL_NUMBER
			-- <Precursor>
		once
			Result := {NATURAL} 1
		ensure then
			class
		end

feature -- Test routines (All)

	test_all
			-- Test every routine of {EFFECTIVE_INTEGER_NUMBER}.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}"
		do
			Precursor {INTEGER_NUMBER_TESTS}
			test_default_create
			test_make
			test_make_from_reference
			test_min_value
			test_max_value
			test_out
			test_debug_output
			test_as_rational_number
		end

feature -- Test routines (Initialization)

	test_default_create
			-- Test {EFFECTIVE_INTEGER_NUMBER}.default_create.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.default_create"
		do
			assert ("default_create", attached (create {like integer_number_to_be_tested}))
		end

	test_make
			-- Test {EFFECTIVE_INTEGER_NUMBER}.make.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.make"
		do
			assert ("make", attached (create {like integer_number_to_be_tested}.make (1)))
			assert ("integer_number_from_native", attached integer_number_from_native (1))
		end

	test_make_from_reference
			-- Test {EFFECTIVE_INTEGER_NUMBER}.make_from_reference.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.make_from_reference"
		do
			assert ("make_from_reference", attached (create {like integer_number_to_be_tested}.make_from_reference (create {EFFECTIVE_INTEGER_NUMBER}.make (1))))
			assert ("integer_number_from_reference", attached integer_number_from_reference (create {EFFECTIVE_INTEGER_NUMBER}.make (1)))
		end

feature -- Test routines (Primitive)

	test_value
			-- Test {EFFECTIVE_INTEGER_NUMBER}.value.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.value"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

feature -- Test routines (Membership)

	test_is_in
			-- <Precursor>
			-- Test {EFFECTIVE_INTEGER_NUMBER}.is_in.
		note
			testing: "covers/{INTEGER_NUMBER}.is_in"
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.is_in"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

	test_is_not_in
			-- <Precursor>
			-- Test {EFFECTIVE_INTEGER_NUMBER}.is_not_in.
		note
			testing: "covers/{INTEGER_NUMBER}.is_not_in"
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.is_not_in"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

feature -- Test routines (Access)

	test_sign
			-- <Precursor>
			-- Test {EFFECTIVE_INTEGER_NUMBER}.sign.
		note
			testing: "covers/{INTEGER_NUMBER}.sign"
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.sign"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

	test_zero
			-- Test {EFFECTIVE_INTEGER_NUMBER}.zero.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.zero"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

	test_one
			-- Test {EFFECTIVE_INTEGER_NUMBER}.one.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.one"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

	test_min_value
			-- Test {EFFECTIVE_INTEGER_NUMBER}.min_value.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.min_value"
		do
			assert ("min_value", attached integer_number_to_be_tested.min_value)
			assert ("class min_value", attached {EFFECTIVE_INTEGER_NUMBER}.min_value)
		end

	test_max_value
			-- Test {EFFECTIVE_INTEGER_NUMBER}.max_value.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.max_value"
		do
			assert ("max_value", attached integer_number_to_be_tested.Max_value)
			assert ("class max_value", attached {EFFECTIVE_INTEGER_NUMBER}.Max_value)
		end

feature -- Test routines (Quality)

	test_is_natural
			-- <Precursor>
			-- Test {EFFECTIVE_INTEGER_NUMBER}.is_natural.
		note
			testing: "covers/{INTEGER_NUMBER}.is_natural"
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.is_natural"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

feature -- Test routines (Output)

	test_out
			-- Test {EFFECTIVE_INTEGER_NUMBER}.out.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.out"
		local
			i: like Integer_number_to_be_tested
		do
			i := 0
			assert ("0", i.debug_output ~ "0")

			i := 1
			assert ("0", i.debug_output ~ "1")

			i := 35
			assert ("0", i.debug_output ~ "35")
		end

feature -- Test routines (Status report)

	test_debug_output
			-- Test {EFFECTIVE_INTEGER_NUMBER}.debug_output.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.debug_output"
		local
			i: like Integer_number_to_be_tested
		do
			i := 0
			assert ("0", i.debug_output ~ "0")

			i := 1
			assert ("0", i.debug_output ~ "1")

			i := 35
			assert ("0", i.debug_output ~ "35")
		end

feature -- Test routines (Comparison)

	test_equals
			-- <Precursor>
			-- Test {EFFECTIVE_INTEGER_NUMBER}.equals.
		note
			testing: "covers/{INTEGER_NUMBER}.equals"
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.equals"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

	test_unequals
			-- <Precursor>
			-- Test {EFFECTIVE_INTEGER_NUMBER}.unequals.
		note
			testing: "covers/{INTEGER_NUMBER}.unequals"
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.unequals"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

	test_is_less
			-- <Precursor>
			-- Test {EFFECTIVE_INTEGER_NUMBER}.is_less.
		note
			testing: "covers/{INTEGER_NUMBER}.is_less"
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.is_less"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

	test_is_less_equal
			-- <Precursor>
			-- Test {EFFECTIVE_INTEGER_NUMBER}.is_less_equal.
		note
			testing: "covers/{INTEGER_NUMBER}.is_less_equal"
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.is_less_equal"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

	test_is_greater
			-- <Precursor>
			-- Test {EFFECTIVE_INTEGER_NUMBER}.is_greater.
		note
			testing: "covers/{INTEGER_NUMBER}.is_greater"
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.is_greater"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

	test_is_greater_equal
			-- <Precursor>
			-- Test {EFFECTIVE_INTEGER_NUMBER}.is_greater_equal.
		note
			testing: "covers/{INTEGER_NUMBER}.is_greater_equal"
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.is_greater_equal"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

	test_three_way_comparison
			-- <Precursor>
			-- Test {EFFECTIVE_INTEGER_NUMBER}.three_way_comparison.
		note
			testing: "covers/{INTEGER_NUMBER}.three_way_comparison"
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.three_way_comparison"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

	test_min
			-- Test {EFFECTIVE_INTEGER_NUMBER}.min.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.min"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

	test_max
			-- Test {EFFECTIVE_INTEGER_NUMBER}.max.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.max"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

feature -- Test routines (Relationship)

	test_divisible
			-- <Precursor>
			-- Test {EFFECTIVE_INTEGER_NUMBER}.divisible.
		note
			testing: "covers/{INTEGER_NUMBER}.divisible"
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.divisible"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

	test_divides
			-- <Precursor>
			-- Test {EFFECTIVE_INTEGER_NUMBER}.divides.
		note
			testing: "covers/{INTEGER_NUMBER}.divides"
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.divides"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

feature -- Test routines (Operation)

	test_modulus
			-- Test {EFFECTIVE_INTEGER_NUMBER}.modulus.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.modulus"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

	test_abs
			-- Test {EFFECTIVE_INTEGER_NUMBER}.abs.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.abs"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

	test_plus
			-- Test {EFFECTIVE_INTEGER_NUMBER}.plus.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.plus"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

	test_identity
			-- <Precursor>
			-- Test {EFFECTIVE_INTEGER_NUMBER}.identity.
		note
			testing: "covers/{INTEGER_NUMBER}.identity"
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.identity"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

	test_minus
			-- Test {EFFECTIVE_INTEGER_NUMBER}.minus.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.minus"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

	test_opposite
			-- Test {EFFECTIVE_INTEGER_NUMBER}.opposite.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.opposite"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

	test_product
			-- Test {EFFECTIVE_INTEGER_NUMBER}.product.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.product"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

	test_integer_quotient
			-- Test {EFFECTIVE_INTEGER_NUMBER}.integer_quotient.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.integer_quotient"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

	test_integer_remainder
			-- Test {EFFECTIVE_INTEGER_NUMBER}.integer_remainder.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.integer_remainder"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

feature -- Test routines (Conversion)

	test_as_rational_number
			-- Test {EFFECTIVE_INTEGER_NUMBER}.as_rational_number.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.as_rational_number"
		local
			i: like integer_number_to_be_tested
		do
			i := integer_number_to_be_tested
			assert ("as_rational_number", attached i.as_rational_number)
			assert ("integer_as_rational", attached integer_as_rational (i))
			assert ("as_rational_number_ok", as_rational_number_ok (i))
		end

	test_to_natural_number
			-- Test {EFFECTIVE_INTEGER_NUMBER}.to_natural_number.
		note
			testing: "covers/{EFFECTIVE_INTEGER_NUMBER}.to_natural_number"
		do
			Precursor {INTEGER_NUMBER_TESTS}
		end

feature -- Properties (Conversion)

	as_rational_number_ok (i: EFFECTIVE_INTEGER_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {EFFECTIVE_INTEGER_NUMBER}.as_rational?
		do
			check
				is_integer: i.as_rational_number.is_integer
			then
				Result := True
			end
		end

feature -- Factory (element to be tested)

	integer_number_to_be_tested: EFFECTIVE_INTEGER_NUMBER
			-- Integer number meant to be under tests
		once
			Result := -43
		ensure then
			class
		end

feature -- Factory

	rational_number_from_pair (p, q: like native_integer_anchor): RATIONAL_NUMBER
			-- <Precursor>
		do
			Result := {EFFECTIVE_RATIONAL_NUMBER_TESTS}.rational_number_from_pair (p, q)
		end

feature -- Conversion

	integer_number_from_native (v: like native_integer_anchor): like integer_number_to_be_tested
			-- `v' converted to an integer number like `integer_number_to_be_tested'
		do
			Result := v
		ensure then
			class
			adjusted_value: Result.value = {like integer_number_to_be_tested}.adjusted_value (v)
		end

	integer_number_from_reference (i: INTEGER_NUMBER): like integer_number_to_be_tested
			-- `i' converted to an integer number like `integer_number_to_be_tested'
		do
			Result := i
		ensure
			class
			same_integer_number: Result ≍ i
		end

	integer_as_rational (i: EFFECTIVE_INTEGER_NUMBER): EFFECTIVE_RATIONAL_NUMBER
			-- `i' converted to an {RATIONAL_NUMBER}
		do
			Result := i
		ensure
			definition: Result ≍ i
		end

feature -- Anchor

	native_integer_anchor: INTEGER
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

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"

end
