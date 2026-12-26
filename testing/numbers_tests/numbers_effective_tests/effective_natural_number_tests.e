note
	description: "Test suite for {EFFECTIVE_NATURAL_NUMBER}"
	author: "Rosivaldo F Alves"
	date: "$Date$"
	revision: "$Revision$"
	testing: "type/manual"

class
	EFFECTIVE_NATURAL_NUMBER_TESTS

inherit
	NATURAL_NUMBER_TESTS
		redefine
			test_value,
			test_all,
			test_is_in,
			test_is_not_in,
			test_zero,
			test_one,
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
			test_plus,
			test_identity,
			test_minus,
			test_product,
			test_natural_quotient,
			test_natural_remainder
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

	two: EFFECTIVE_NATURAL_NUMBER
			-- <Precursor>
		once
			Result := {NATURAL} 2
		ensure then
			class
		end

feature -- Test routines (All)

	test_all
			-- Test every routine of {EFFECTIVE_NATURAL_NUMBER}.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}"
		do
			Precursor {NATURAL_NUMBER_TESTS}
			test_default_create
			test_make
			test_make_from_reference
			test_Max_value
			test_out
			test_debug_output
			test_as_integer_number
			test_as_rational_number
		end

feature -- Test routines (Initialization)

	test_default_create
			-- Test {EFFECTIVE_NATURAL_NUMBER}.default_create.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.default_create"
		do
			assert ("default_create", attached (create {like natural_number_to_be_tested}))
		end

	test_make
			-- Test {EFFECTIVE_NATURAL_NUMBER}.make.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.make"
		do
			assert ("make", attached (create {like natural_number_to_be_tested}.make (1)))
			assert ("natural_number_from_native", attached natural_number_from_native (1))
		end

	test_make_from_reference
			-- Test {EFFECTIVE_NATURAL_NUMBER}.make_from_reference.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.make_from_reference"
		do
			assert ("make_from_reference", attached (create {like natural_number_to_be_tested}.make_from_reference (create {EFFECTIVE_NATURAL_NUMBER}.make (1))))
			assert ("natural_number_from_reference", attached natural_number_from_reference (create {EFFECTIVE_NATURAL_NUMBER}.make (1)))
		end

feature -- Test routines (Primitive)

	test_value
			-- Test {EFFECTIVE_NATURAL_NUMBER}.value.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.value"
		do
			Precursor {NATURAL_NUMBER_TESTS}
		end

feature -- Test routines (Membership)

	test_is_in
			-- <Precursor>
			-- Test {EFFECTIVE_NATURAL_NUMBER}.is_in.
		note
			testing: "covers/{NATURAL_NUMBER}.is_in"
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.is_in"
		do
			Precursor {NATURAL_NUMBER_TESTS}
		end

	test_is_not_in
			-- <Precursor>
			-- Test {EFFECTIVE_NATURAL_NUMBER}.is_not_in.
		note
			testing: "covers/{NATURAL_NUMBER}.is_not_in"
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.is_not_in"
		do
			Precursor {NATURAL_NUMBER_TESTS}
		end

feature -- Test routines (Access)

	test_zero
			-- Test {EFFECTIVE_NATURAL_NUMBER}.zero.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.zero"
		do
			Precursor {NATURAL_NUMBER_TESTS}
		end

	test_one
			-- Test {EFFECTIVE_NATURAL_NUMBER}.one.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.one"
		do
			Precursor {NATURAL_NUMBER_TESTS}
		end

	test_max_value
			-- Test {EFFECTIVE_NATURAL_NUMBER}.max_value.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.max_value"
		do
			assert ("max_value", attached natural_number_to_be_tested.max_value)
			assert ("class max_value", attached {EFFECTIVE_NATURAL_NUMBER}.max_value)
		end

feature -- Test routines (Output)

	test_out
			-- Test {EFFECTIVE_NATURAL_NUMBER}.out.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.out"
		local
			n: like Natural_number_to_be_tested
		do
			n := {NATURAL} 0
			assert ("0", n.debug_output ~ "0")

			n := {NATURAL} 1
			assert ("0", n.debug_output ~ "1")

			n := {NATURAL} 35
			assert ("0", n.debug_output ~ "35")
		end

feature -- Test routines (Status report)

	test_debug_output
			-- Test {EFFECTIVE_NATURAL_NUMBER}.debug_output.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.debug_output"
		local
			n: like Natural_number_to_be_tested
		do
			n := {NATURAL} 0
			assert ("0", n.debug_output ~ "0")

			n := {NATURAL} 1
			assert ("0", n.debug_output ~ "1")

			n := {NATURAL} 35
			assert ("0", n.debug_output ~ "35")
		end

feature -- Test routines (Comparison)

	test_equals
			-- <Precursor>
			-- Test {EFFECTIVE_NATURAL_NUMBER}.equals.
		note
			testing: "covers/{NATURAL_NUMBER}.equals"
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.equals"
		do
			Precursor {NATURAL_NUMBER_TESTS}
		end

	test_unequals
			-- <Precursor>
			-- Test {EFFECTIVE_NATURAL_NUMBER}.unequals.
		note
			testing: "covers/{NATURAL_NUMBER}.unequals"
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.unequals"
		do
			Precursor {NATURAL_NUMBER_TESTS}
		end

	test_is_less
			-- <Precursor>
			-- Test {EFFECTIVE_NATURAL_NUMBER}.is_less.
		note
			testing: "covers/{NATURAL_NUMBER}.is_less"
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.is_less"
		do
			Precursor {NATURAL_NUMBER_TESTS}
		end

	test_is_less_equal
			-- <Precursor>
			-- Test {EFFECTIVE_NATURAL_NUMBER}.is_less_equal.
		note
			testing: "covers/{NATURAL_NUMBER}.is_less_equal"
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.is_less_equal"
		do
			Precursor {NATURAL_NUMBER_TESTS}
		end

	test_is_greater
			-- <Precursor>
			-- Test {EFFECTIVE_NATURAL_NUMBER}.is_greater.
		note
			testing: "covers/{NATURAL_NUMBER}.is_greater"
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.is_greater"
		do
			Precursor {NATURAL_NUMBER_TESTS}
		end

	test_is_greater_equal
			-- <Precursor>
			-- Test {EFFECTIVE_NATURAL_NUMBER}.is_greater_equal.
		note
			testing: "covers/{NATURAL_NUMBER}.is_greater_equal"
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.is_greater_equal"
		do
			Precursor {NATURAL_NUMBER_TESTS}
		end

	test_three_way_comparison
			-- Test {EFFECTIVE_NATURAL_NUMBER}.three_way_comparison.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.three_way_comparison"
		do
			Precursor {NATURAL_NUMBER_TESTS}
		end

	test_min
			-- Test {EFFECTIVE_NATURAL_NUMBER}.min.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.min"
		do
			Precursor {NATURAL_NUMBER_TESTS}
		end

	test_max
			-- Test {EFFECTIVE_NATURAL_NUMBER}.max.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.max"
		do
			Precursor {NATURAL_NUMBER_TESTS}
		end

feature -- Test routines (Relationship)

	test_divisible
			-- <Precursor>
			-- Test {EFFECTIVE_NATURAL_NUMBER}.divisible.
		note
			testing: "covers/{NATURAL_NUMBER}.divisible"
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.divisible"
		do
			Precursor {NATURAL_NUMBER_TESTS}
		end

	test_divides
			-- <Precursor>
			-- Test {EFFECTIVE_NATURAL_NUMBER}.divides.
		note
			testing: "covers/{NATURAL_NUMBER}.divides"
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.divides"
		do
			Precursor {NATURAL_NUMBER_TESTS}
		end

feature -- Test routines (Operation)

	test_plus
			-- Test {EFFECTIVE_NATURAL_NUMBER}.plus.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.plus"
		do
			Precursor {NATURAL_NUMBER_TESTS}
		end

	test_identity
			-- <Precursor>
			-- Test {EFFECTIVE_NATURAL_NUMBER}.identity.
		note
			testing: "covers/{NATURAL_NUMBER}.identity"
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.identity"
		do
			Precursor {NATURAL_NUMBER_TESTS}
		end

	test_minus
			-- Test {EFFECTIVE_NATURAL_NUMBER}.minus.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.minus"
		do
			Precursor {NATURAL_NUMBER_TESTS}
		end

	test_product
			-- Test {EFFECTIVE_NATURAL_NUMBER}.product.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.product"
		do
			Precursor {NATURAL_NUMBER_TESTS}
		end

	test_natural_quotient
			-- Test {EFFECTIVE_NATURAL_NUMBER}.natural_quotient.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.natural_quotient"
		do
			Precursor {NATURAL_NUMBER_TESTS}
		end

	test_natural_remainder
			-- Test {EFFECTIVE_NATURAL_NUMBER}.natural_remainder.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.natural_remainder"
		do
			Precursor {NATURAL_NUMBER_TESTS}
		end

feature -- Test routines (Conversion)

	test_as_rational_number
			-- Test {EFFECTIVE_NATURAL_NUMBER}.as_rational_number.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.as_rational_number"
		local
			n: like natural_number_to_be_tested
		do
			n := natural_number_to_be_tested
			assert ("as_rational", attached n.as_rational_number)
			assert ("natural_as_rational", attached natural_as_rational (n))
			assert ("as_rational_number_ok", as_rational_number_ok (n))
		end

	test_as_integer_number
			-- Test {EFFECTIVE_NATURAL_NUMBER}.as_integer_number.
		note
			testing: "covers/{EFFECTIVE_NATURAL_NUMBER}.as_integer_number"
		local
			n: like natural_number_to_be_tested
		do
			n := natural_number_to_be_tested
			assert ("as_integer", attached n.as_integer_number)
			assert ("natural_as_integer", attached natural_as_integer (n))
			assert ("as_integer_number_ok", as_integer_number_ok (n))
		end

feature -- Factory (element to be tested)

	natural_number_to_be_tested: EFFECTIVE_NATURAL_NUMBER
			-- Natural number meant to be under tests
		once
			Result := {NATURAL} 114
		ensure then
			class
		end

	integer_number_from_native (v: like native_integer_anchor): EFFECTIVE_INTEGER_NUMBER
			-- `v' converted to an {EFFECTIVE_INTEGER_NUMBER}
		do
			Result := v
		ensure then
			class
			adjusted_value: Result.value = {EFFECTIVE_INTEGER_NUMBER}.adjusted_value (v)
		end

feature -- Factory

	rational_number_from_pair (p, q: like native_integer_anchor): EFFECTIVE_RATIONAL_NUMBER
			-- <Precursor>
		do
			Result := {EFFECTIVE_RATIONAL_NUMBER_TESTS}.rational_number_from_pair (p, q)
		end

	natural_number_from_native (v: like native_natural_anchor): like natural_number_to_be_tested
			-- `v' converted to a natural number like `natural_number_to_be_tested'
		do
			Result := v
		ensure then
			class
			adjusted_value: Result.value = {like natural_number_to_be_tested}.adjusted_value (v)
		end

	natural_number_from_reference (n: NATURAL_NUMBER): like natural_number_to_be_tested
			-- `n' converted to a natural number like `natural_number_to_be_tested'
		do
			Result := n
		ensure
			class
			same_natural_number: Result ≍ n
		end

feature -- Conversion

	natural_as_rational (n: EFFECTIVE_NATURAL_NUMBER): EFFECTIVE_RATIONAL_NUMBER
			-- `n' converted to an {EFFECTIVE_RATIONAL_NUMBER}
		do
			Result := n
		ensure
			definition: Result ≍ n
		end

	natural_as_integer (n: EFFECTIVE_NATURAL_NUMBER): EFFECTIVE_INTEGER_NUMBER
			-- `n' converted to an {EFFECTIVE_INTEGER_NUMBER}
		do
			Result := n
		ensure
			definition: Result ≍ n
		end

feature -- Properties (Conversion)

	as_rational_number_ok (n: EFFECTIVE_NATURAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {EFFECTIVE_NATURAL_NUMBER}.as_rational_number?
		do
			check
				is_integer: n.as_rational_number.is_integer
				is_natural: n.as_rational_number.is_natural
			then
				Result := True
			end
		end

	as_integer_number_ok (n: EFFECTIVE_NATURAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {EFFECTIVE_NATURAL_NUMBER}.as_integer_number?
		do
			check
				is_natural: n.as_integer_number.is_natural
			then
				Result := True
			end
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

	native_natural_anchor: NATURAL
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
