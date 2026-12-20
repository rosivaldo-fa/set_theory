note
	description: "Test suite for {EFFECTIVE_RATIONAL_NUMBER}"
	author: "Rosivaldo F Alves"
	date: "$Date$"
	revision: "$Revision$"
	testing: "type/manual"

class
	EFFECTIVE_RATIONAL_NUMBER_TESTS

inherit
	RATIONAL_NUMBER_TESTS
		rename
			test_p as test_numerator,
			test_q as test_denominator
		redefine
			test_all,
			test_numerator,
			test_denominator,
			test_is_in,
			test_is_not_in,
			test_sign,
			test_zero,
			test_one,
			test_is_integer,
			test_is_natural,
			test_is_invertible,
			test_equals,
			test_unequals,
			test_is_less,
			test_is_less_equal,
			test_is_greater,
			test_is_greater_equal,
			test_three_way_comparison,
			test_min,
			test_max,
			test_multipliable,
			test_divisible,
			test_modulus,
			test_abs,
			test_plus,
			test_identity,
			test_minus,
			test_opposite,
			test_product,
			test_quotient,
			test_reciprocal,
			test_inverse,
			test_to_integer_number,
			test_to_natural_number,
			test_converted_integer,
			test_gcd,
			test_div,
			test_rem,
			test_integer_product_overflows,
			multipliable_ok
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
			-- Test every routine of {EFFECTIVE_RATIONAL_NUMBER}.
		note
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
			test_default_create
			test_make
			test_make_from_reference
			test_min_value
			test_max_value
			test_out
			test_debug_output
		end

feature -- Test routines (Initialization)

	test_default_create
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.default_create.
		note
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.default_create"
		do
			assert ("default_create", attached (create {like rational_number_to_be_tested}))
		end

	test_make
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.make.
		note
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.make"
		do
			assert ("make", attached (create {like rational_number_to_be_tested}.make (integer_number_from_native (5), integer_number_from_native (-3))))
		end

	test_make_from_reference
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.make_from_reference.
		note
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.make_from_reference"
		do
			assert ("make_from_reference", attached (create {like rational_number_to_be_tested}.make_from_reference (rational_number_to_be_tested)))
			assert ("rational_from_reference", attached rational_number_from_reference (rational_number_to_be_tested))
		end

feature -- Test routines (Primitive)

	test_numerator
			-- Test every routine of {EFFECTIVE_RATIONAL_NUMBER}.numerator.
		note
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.numerator"
		local
			pq: like rational_number_to_be_tested
		do
			pq := rational_number_to_be_tested
			assert ("numerator", attached pq.numerator)
		end

	test_denominator
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.denominator.
		note
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.denominator"
		local
			pq: like rational_number_to_be_tested
		do
			pq := rational_number_to_be_tested
			assert ("denominator", attached pq.denominator)
		end

feature -- Test routines (Membership)

	test_is_in
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.is_in.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_in"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.is_in"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_is_not_in
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.is_not_in.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_not_in"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.is_not_in"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

feature -- Test routines (Access)

	test_sign
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.sign.
		note
			testing: "covers/{RATIONAL_NUMBER}.sign"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.sign"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_zero
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.zero.
		note
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.zero"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_one
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.one.
		note
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.one"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_min_value
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.min_value.
		note
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.min_value"
		do
			assert ("min_value", attached rational_number_to_be_tested.min_value)
			assert ("class min_value", attached {EFFECTIVE_RATIONAL_NUMBER}.min_value)
		end

	test_max_value
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.max_value.
		note
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.max_value"
		do
			assert ("max_value", attached rational_number_to_be_tested.Max_value)
			assert ("class max_value", attached {EFFECTIVE_RATIONAL_NUMBER}.Max_value)
		end

feature -- Test routines (Quality)

	test_is_integer
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.is_integer.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_integer"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.is_integer"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_is_natural
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.is_natural.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_natural"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.is_natural"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_is_invertible
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.is_invertible.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_invertible"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.is_invertible"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

feature -- Test routines (Output)

	test_out
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.out.
		note
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.out"
		do
			assert ("out", attached rational_number_to_be_tested.out)
		end

feature -- Test routines (Status report)

	test_debug_output
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.debug_output.
		note
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.debug_output"
		do
			assert ("debug_output", attached rational_number_to_be_tested.debug_output)
		end

feature -- Test routines (Comparison)

	test_equals
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.equals.
		note
			testing: "covers/{RATIONAL_NUMBER}.equals"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.equals"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_unequals
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.unequals.
		note
			testing: "covers/{RATIONAL_NUMBER}.unequals"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.unequals"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_is_less
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.is_less.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_less"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.is_less"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_is_less_equal
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.is_less_equal.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_less_equal"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.is_less_equal"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_is_greater
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.is_greater.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_greater"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.is_greater"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_is_greater_equal
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.is_greater_equal.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_greater_equal"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.is_greater_equal"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_three_way_comparison
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.three_way_comparison.
		note
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.three_way_comparison"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_min
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.min.
		note
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.min"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_max
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.max.
		note
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.max"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

feature -- Test routines (Relationship)

	test_multipliable
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.multipliable.
		note
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.multipliable"
		local
			pq: like rational_number_to_be_tested
			pq2: RATIONAL_NUMBER
		do
			Precursor {RATIONAL_NUMBER_TESTS}
			pq := rational_number_from_pair (7, 127)
			pq2 := rational_number_from_pair (5, 3)
			check
				good_divisor: pq.q.divisible (gcd (pq2.p, pq.q)) -- pq.q /= 0
				good_divisor2: pq2.q.divisible (gcd (pq.p, pq2.q)) -- pq2.q /= 0
			end
			assert (
					"even when overflows",
					pq.integer_product_overflows (pq.q // gcd (pq2.p, pq.q), pq2.q // gcd (pq.p, pq2.q)) and
					(pq.q // gcd (pq2.p, pq.q)) ⋅ (pq2.q // gcd (pq.p, pq2.q)) ≭ Zero ⇒
					pq.multipliable (pq2)
				)
			assert ("even when overflows ok", multipliable_ok (pq, pq2))
		end

	test_divisible
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.divisible.
		note
			testing: "covers/{RATIONAL_NUMBER}.divisible"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.divisible"
		local
			pq: like rational_number_to_be_tested
			pq2: RATIONAL_NUMBER
		do
			Precursor {RATIONAL_NUMBER_TESTS}
			pq := rational_number_from_pair (7, 127)
			pq2 := rational_number_from_pair (3, 5)
			check
				good_divisor: pq.q.divisible (gcd (pq2.q, pq.q)) -- pq.q, pq2.q /= 0
				good_divisor2: pq2 ≭ zero ⇒ pq2.p.divisible (gcd (pq.p, pq2.p)) -- pq2.p /= 0 ⇐ pq2 ≭ zero
			end
			assert (
					"even when overflows",
					pq2 ≭ zero and then pq.integer_product_overflows (pq.q // gcd (pq2.q, pq.q), pq2.p // gcd (pq.p, pq2.p)) and
					(pq.q // gcd (pq2.q, pq.q)) ⋅ (pq2.p // gcd (pq.p, pq2.p)) ≭ Zero ⇒
					pq.divisible (pq2)
				)
			assert ("even when overflows ok", divisible_ok (pq, pq2))
		end

feature -- Test routines (Operation)

	test_modulus
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.modulus.
		note
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.modulus"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_abs
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.abs.
		note
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.abs"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_plus
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.plus.
		note
			testing: "covers/{RATIONAL_NUMBER}.plus"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.plus"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_identity
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.identity.
		note
			testing: "covers/{RATIONAL_NUMBER}.identity"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.identity"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_minus
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.minus.
		note
			testing: "covers/{RATIONAL_NUMBER}.minus"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.minus"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_opposite
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.opposite.
		note
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.opposite"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_product
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.product.
		note
			testing: "covers/{RATIONAL_NUMBER}.product"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.product"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_quotient
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.quotient.
		note
			testing: "covers/{RATIONAL_NUMBER}.quotient"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.quotient"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_reciprocal
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.reciprocal.
		note
			testing: "covers/{RATIONAL_NUMBER}.reciprocal"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.reciprocal"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_inverse
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.inverse.
		note
			testing: "covers/{RATIONAL_NUMBER}.inverse"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.inverse"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

feature -- Test routines (Conversion)

	test_to_integer_number
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.to_integer_number.
		note
			testing: "covers/{RATIONAL_NUMBER}.to_integer_number"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.to_integer_number"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_to_natural_number
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.to_natural_number.
		note
			testing: "covers/{RATIONAL_NUMBER}.to_natural_number"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.to_natural_number"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

feature -- Test routines (Factory)

	test_converted_integer
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.converted_integer.
		note
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.converted_integer"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

feature -- Test routines (Math)

	test_gcd
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.gcd.
		note
			testing: "covers/{RATIONAL_NUMBER}.gcd"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.gcd"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_div
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.div.
		note
			testing: "covers/{RATIONAL_NUMBER}.div"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.div"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

	test_rem
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.rem.
		note
			testing: "covers/{RATIONAL_NUMBER}.rem"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.rem"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

feature -- Test routines (Predicate)

	test_integer_product_overflows
			-- <Precursor>
			-- Test {EFFECTIVE_RATIONAL_NUMBER}.integer_product_overflows.
		note
			testing: "covers/{RATIONAL_NUMBER}.integer_product_overflows"
			testing: "covers/{EFFECTIVE_RATIONAL_NUMBER}.integer_product_overflows"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
		end

feature -- Properties (Relationship)

	multipliable_ok (pq, pq2: RATIONAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {STI_RATIONAL_NUMBER}.multipliable?
		do
			if Precursor {RATIONAL_NUMBER_TESTS} (pq, pq2) then
				check
					gcd1: attached gcd (pq2.p, pq.q) as gcd1
					gcd2: attached gcd (pq.p, pq2.q) as gcd2
					good_divisor: pq.q.divisible (gcd1) -- gcd /= 0 ⇐ pq.q /= 0
					good_divisor2: pq2.q.divisible (gcd2) -- gcd2 /= 0 ⇐ pq2.q /= 0
					accepted_overflow:
						{EFFECTIVE_RATIONAL_NUMBER}.integer_product_overflows (pq.q // gcd1, pq2.q // gcd2) and (pq.q // gcd1) ⋅ (pq2.q // gcd2) ≭ Zero ⇒
						pq.multipliable (pq2)
				then
					Result := True
				end
			end
		end

	divisible_ok (pq: EFFECTIVE_RATIONAL_NUMBER; pq2: RATIONAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {STI_RATIONAL_NUMBER}.divisible?
		do
			check
				good_divisor: pq.q.divisible (gcd (pq2.q, pq.q)) -- pq2.q, pq.q /= 0
				good_divisor2: pq2.p ≭ Zero ⇒ pq2.p.divisible (gcd (pq.p, pq2.p))
				when_divisible: pq.divisible (pq2) ⇒
					pq2.p ≭ Zero and then ((pq.q // gcd (pq2.q, pq.q)) ⋅ (pq2.p // gcd (pq.p, pq2.p))) ≭ Zero
			then
				Result := True
			end
		end

feature -- Factory (element to be tested)

	rational_number_to_be_tested: EFFECTIVE_RATIONAL_NUMBER
			-- Rational number meant to be under tests
		once
			Result := integer_number_from_native (7) / integer_number_from_native (-39)
		ensure then
			class
		end

feature -- Conversion

	integer_number_from_native (v: like {EFFECTIVE_INTEGER_NUMBER_TESTS}.native_integer_anchor):
		like {EFFECTIVE_INTEGER_NUMBER_TESTS}.integer_number_to_be_tested
			-- `v' converted to an integer number like {EFFECTIVE_INTEGER_NUMBER_TESTS}.integer_number_to_be_tested
		do
			Result := v
		ensure then
			class
			adjusted_value: Result.value = {like {EFFECTIVE_INTEGER_NUMBER_TESTS}.integer_number_to_be_tested}.adjusted_value (v)
		end

	rational_number_from_reference (pq: RATIONAL_NUMBER): like rational_number_to_be_tested
			-- `pq' converted to a rational number like `rational_number_to_be_tested'
		do
			Result := pq
		ensure
			class
			same_rational_number: Result ≍ pq
		end

	rational_number_from_pair (p, q: like native_integer_anchor): like rational_number_to_be_tested
			-- <Precursor>
		do
			create Result.make (integer_number_from_native (p), integer_number_from_native (q))
		end

feature -- Anchor

	native_integer_anchor: INTEGER
			-- Anchor for the native representation of the value of an integer number
			--| TODO: Make it target dependant.
		do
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
