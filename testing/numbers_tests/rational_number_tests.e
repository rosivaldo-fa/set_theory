note
	description: "Test suite for {RATIONAL_NUMBER}"
	author: "Rosivaldo F Alves"
	date: "$Date$"
	revision: "$Revision$"
	testing: "type/manual"

deferred class
	RATIONAL_NUMBER_TESTS

inherit
	ELEMENT_TESTS
		rename
			test_is_in as test_element_is_in,
			test_is_not_in as test_element_is_not_in,
			element_to_be_tested as rational_number_to_be_tested,
			is_not_in_ok as element_is_not_in_ok
		undefine
			rational_number_to_be_tested
		redefine
			test_all
		end

feature -- Access

	zero: like natural_anchor
			-- The natural number 0
		deferred
		ensure
			definition: Result.value = 0
		end

	one: like natural_anchor
			-- The natural number 1
		deferred
		ensure
			definition: Result.value = 1
		end

feature -- Test routines (All)

	test_all
			-- Test every routine of {RATIONAL_NUMBER}.
		note
			testing: "covers/{RATIONAL_NUMBER}"
		do
			Precursor {ELEMENT_TESTS}
			test_p
			test_numerator
			test_q
			test_is_in
			test_is_not_in
			test_sign
			test_zero
			test_one
			test_is_integer
			test_is_natural
			test_is_invertible
			test_equals
			test_unequals
			test_is_less
			test_is_less_equal
			test_is_greater
			test_is_greater_equal
			test_three_way_comparison
			test_min
			test_max
			test_multipliable
			test_divisible
			test_modulus
			test_abs
			test_plus
			test_identity
			test_minus
			test_opposite
			test_product
			test_reciprocal
			test_inverse
			test_to_integer_number
			test_to_natural_number
			test_converted_integer
			test_gcd
			test_div
			test_rem
			test_integer_product_overflows
		end

feature -- Test routines (Primitive)

	test_p
			-- Test {RATIONAL_NUMBER}.p.
		note
			testing: "covers/{RATIONAL_NUMBER}.p"
		local
			pq: like rational_number_to_be_tested
		do
			pq := rational_number_to_be_tested
			assert ("p", attached pq.p)
		end

	test_numerator
			-- Test {RATIONAL_NUMBER}.numerator.
		note
			testing: "covers/{RATIONAL_NUMBER}.numerator"
		local
			pq: like rational_number_to_be_tested
		do
			pq := rational_number_to_be_tested
			assert ("numerator", attached pq.numerator)
		end

	test_q
			-- Test {RATIONAL_NUMBER}.q.
		note
			testing: "covers/{RATIONAL_NUMBER}.q"
		local
			pq: like rational_number_to_be_tested
		do
			pq := rational_number_to_be_tested
			assert ("q", attached pq.q)
		end

feature -- Test routines (Membership)

	test_is_in
			-- Test {RATIONAL_NUMBER}.is_in.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_in"
		local
			pq: like rational_number_to_be_tested
			s: SET [RATIONAL_NUMBER]
		do
			pq := rational_number_to_be_tested
			create {EFFECTIVE_SET [RATIONAL_NUMBER]} s
			s := s.extended (pq, create {REFERENCE_EQUALITY [RATIONAL_NUMBER]})
			assert ("pq ∈ s", pq ∈ s)

			s := s / pq
			assert ("not (pq ∈ s)", not (pq ∈ s))
		end

	test_is_not_in
			-- Test {RATIONAL_NUMBER}.is_not_in.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_not_in"
		local
			pq: like rational_number_to_be_tested
			s: SET [RATIONAL_NUMBER]
		do
			pq := rational_number_to_be_tested
			create {EFFECTIVE_SET [RATIONAL_NUMBER]} s
			assert ("pq ∉ s", pq ∉ s)
			assert ("pq ∉ s ok", is_not_in_ok (pq, s))

			s := s.extended (pq, create {REFERENCE_EQUALITY [RATIONAL_NUMBER]})
			assert ("not (pq ∉ s)", not (pq ∉ s))
			assert ("not (pq ∉ s) ok", is_not_in_ok (pq, s))
		end

feature -- Test routines (Access)

	test_sign
			-- Test {RATIONAL_NUMBER}.sign.
		note
			testing: "covers/{RATIONAL_NUMBER}.sign"
		local
			pq: like rational_number_to_be_tested
		do
			pq := rational_number_from_pair (-5, 13)
			assert ("negative", - one ≍ pq.sign)

			pq := Zero
			assert ("unchanged zero", (- pq).sign ≍ zero)
			assert ("just zero", pq.sign ≍ zero)

			pq := rational_number_from_pair (-23, -12)
			assert ("positive", pq.sign ≍ one)

			assert ("sign", attached rational_number_to_be_tested.sign)
		end

	test_zero
			-- Test {RATIONAL_NUMBER}.zero.
		note
			testing: "covers/{RATIONAL_NUMBER}.zero"
		do
			assert ("zero", attached rational_number_to_be_tested.Zero)
		end

	test_one
			-- Test {RATIONAL_NUMBER}.one.
		note
			testing: "covers/{RATIONAL_NUMBER}.one"
		do
			assert ("one", attached rational_number_to_be_tested.One)
		end

feature -- Test routines (Quality)

	test_is_integer
			-- Test {RATIONAL_NUMBER}.is_integer.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_integer"
		local
			pq: like rational_number_to_be_tested
		do
			pq := rational_number_from_pair (120, -30)
			assert ("pq.is_integer", pq.is_integer)

			pq := rational_number_from_pair (120, 119)
			assert ("not pq.is_integer", not pq.is_integer)

			pq := rational_number_to_be_tested
			assert ("is_integer", pq.is_integer ⇒ True)
		end

	test_is_natural
			-- Test {RATIONAL_NUMBER}.is_natural.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_natural"
		local
			pq: like rational_number_to_be_tested
		do
			pq := rational_number_from_pair (120, -30)
			assert ("negative", not pq.is_natural)

			pq := rational_number_from_pair (120, 119)
			assert ("not even integer", not pq.is_natural)

			pq := rational_number_from_pair (120, 30)
			assert ("natural", pq.is_natural)

			pq := rational_number_to_be_tested
			assert ("is_natural", pq.is_natural ⇒ True)
		end

	test_is_invertible
			-- Test {RATIONAL_NUMBER}.is_invertible.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_invertible"
		local
			pq: like rational_number_to_be_tested
		do
			pq := rational_number_from_pair (120, 30)
			assert ("pq.is_invertible", pq.is_invertible)

			pq := rational_number_from_pair (0, 30)
			assert ("not pq.is_invertible", not pq.is_invertible)

			pq := rational_number_to_be_tested
			assert ("is_invertible", pq.is_invertible ⇒ True)
		end

feature -- Test routines (Comparison)

	test_equals
			-- Test {RATIONAL_NUMBER}.equals.
		note
			testing: "covers/{RATIONAL_NUMBER}.equals"
		local
			pq: like rational_number_to_be_tested
			pq2: RATIONAL_NUMBER
		do
			pq := rational_number_to_be_tested
			assert ("same_entity", pq ≍ pq)
			assert ("same_entity_ok", equals_ok (pq, pq, pq))

			pq := rational_number_to_be_tested
			pq2 := rational_number_from_pair (pq.p.value, pq.q.value)
			assert ("same_rational", pq ≍ pq2)
			assert ("same_rational ok", equals_ok (pq, pq2, rational_number_from_pair (pq2.p.value, pq2.q.value)))

			pq := rational_number_to_be_tested
			pq2 := rational_number_from_pair (15, -57)
			assert ("some_rational_number", pq ≍ pq2 ⇒ True)
			assert ("equals_ok", equals_ok (pq, pq2, rational_number_from_pair (91, 112)))
		end

	test_unequals
			-- Test {RATIONAL_NUMBER}.unequals.
		note
			testing: "covers/{RATIONAL_NUMBER}.unequals"
		local
			pq: like rational_number_to_be_tested
			pq2: RATIONAL_NUMBER
			q2: INTEGER_NUMBER
		do
			pq := rational_number_to_be_tested
			q2 := pq.q + one
			if q2 ≍ zero then
				q2 := q2 + one
			end
			pq2 := rational_number_from_pair (pq.p.value, q2.value)
			assert ("pq ≭ pq2", pq ≭ pq2)
			assert ("pq ≭ pq2 ok", unequals_ok (pq, pq2))

			pq := rational_number_to_be_tested
			pq2 := rational_number_from_pair (pq.p.value, pq.q.value)
			assert ("not (pq ≭ pq2)", not (pq ≭ pq2))
			assert ("not (pq ≭ pq2) ok", unequals_ok (pq, pq2))

			pq := rational_number_to_be_tested
			pq2 := rational_number_from_pair (15, -57)
			assert ("unequals", pq ≭ pq2 ⇒ True)
			assert ("unequals ok", unequals_ok (pq, pq2))
		end

	test_is_less
			-- Test {RATIONAL_NUMBER}.is_less.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_less"
		local
			pq: like rational_number_to_be_tested
			pq2: RATIONAL_NUMBER
		do
			pq := rational_number_from_pair (24, 15)
			pq2 := rational_number_from_pair (24, 14)
			assert ("pq < pq2", pq < pq2)
			assert ("pq < pq2 ok", is_less_ok (pq, pq2, rational_number_from_pair (63, -14)))

			pq := rational_number_from_pair (74, 26)
			pq2 := rational_number_from_pair (37, 13)
			assert ("same_rational", not (pq < pq2))
			assert ("same_rational ok", is_less_ok (pq, pq2, rational_number_from_pair (36, -41)))

			pq := rational_number_from_pair (33, 94)
			pq2 := rational_number_from_pair (32, 94)
			assert ("pq > pq2", not (pq < pq2))
			assert ("pq > pq2 ok", is_less_ok (pq, pq2, rational_number_from_pair (54, 15)))

			pq := rational_number_to_be_tested
			pq2 := rational_number_from_pair (15, -57)
			assert ("is_less", pq < pq2 ⇒ True)
			assert ("is_less ok", is_less_ok (pq, pq2, rational_number_from_pair (-15, 90)))
		end

	test_is_less_equal
			-- Test {RATIONAL_NUMBER}.is_less_equal.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_less_equal"
		local
			pq: like rational_number_to_be_tested
			pq2: RATIONAL_NUMBER
		do
			pq := rational_number_from_pair (24, 15)
			pq2 := rational_number_from_pair (24, 14)
			assert ("pq ≤ pq2", pq ≤ pq2)
			assert ("pq ≤ pq2 ok", is_less_equal_ok (pq, pq2, rational_number_from_pair (63, -14)))

			pq := rational_number_from_pair (74, 26)
			pq2 := rational_number_from_pair (37, 13)
			assert ("same_rational", pq ≤ pq2)
			assert ("same_rational ok", is_less_equal_ok (pq, pq2, rational_number_from_pair (36, -41)))

			pq := rational_number_from_pair (33, 94)
			pq2 := rational_number_from_pair (32, 94)
			assert ("pq > pq2", not (pq ≤ pq2))
			assert ("pq > pq2 ok", is_less_equal_ok (pq, pq2, rational_number_from_pair (54, 15)))

			pq := rational_number_to_be_tested
			pq2 := rational_number_from_pair (15, -57)
			assert ("is_less_equal", pq ≤ pq2 ⇒ True)
			assert ("is_less_equal ok", is_less_equal_ok (pq, pq2, rational_number_from_pair (-15, 90)))
		end

	test_is_greater
			-- Test {RATIONAL_NUMBER}.is_greater.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_greater"
		local
			pq: like rational_number_to_be_tested
			pq2: RATIONAL_NUMBER
		do
			pq := rational_number_from_pair (24, 15)
			pq2 := rational_number_from_pair (24, 16)
			assert ("pq > pq2", pq > pq2)
			assert ("pq > pq2 ok", is_greater_ok (pq, pq2, rational_number_from_pair (63, -14)))

			pq := rational_number_from_pair (74, 26)
			pq2 := rational_number_from_pair (37, 13)
			assert ("same_rational", not (pq > pq2))
			assert ("same_rational ok", is_greater_ok (pq, pq2, rational_number_from_pair (36, -41)))

			pq := rational_number_from_pair (33, 94)
			pq2 := rational_number_from_pair (34, 94)
			assert ("pq < pq2", not (pq > pq2))
			assert ("pq < pq2 ok", is_greater_ok (pq, pq2, rational_number_from_pair (54, 15)))

			pq := rational_number_to_be_tested
			pq2 := rational_number_from_pair (15, -57)
			assert ("is_greater", pq > pq2 ⇒ True)
			assert ("is_greater ok", is_greater_ok (pq, pq2, rational_number_from_pair (-15, 90)))
		end

	test_is_greater_equal
			-- Test {RATIONAL_NUMBER}.is_greater_equal.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_greater_equal"
		local
			pq: like rational_number_to_be_tested
			pq2: RATIONAL_NUMBER
		do
			pq := rational_number_from_pair (24, 15)
			pq2 := rational_number_from_pair (24, 16)
			assert ("pq ≥ pq2", pq ≥ pq2)
			assert ("pq ≥ pq2 ok", is_greater_equal_ok (pq, pq2, rational_number_from_pair (63, -14)))

			pq := rational_number_from_pair (74, 26)
			pq2 := rational_number_from_pair (37, 13)
			assert ("same_rational", pq ≥ pq2)
			assert ("same_rational ok", is_greater_equal_ok (pq, pq2, rational_number_from_pair (36, -41)))

			pq := rational_number_from_pair (33, 94)
			pq2 := rational_number_from_pair (34, 94)
			assert ("pq < pq2", not (pq ≥ pq2))
			assert ("pq < pq2 ok", is_greater_equal_ok (pq, pq2, rational_number_from_pair (54, 15)))

			pq := rational_number_to_be_tested
			pq2 := rational_number_from_pair (15, -57)
			assert ("is_greater_equal", pq ≥ pq2 ⇒ True)
			assert ("is_greater_equal ok", is_greater_equal_ok (pq, pq2, rational_number_from_pair (-15, 90)))
		end

	test_three_way_comparison
			-- Test {RATIONAL_NUMBER}.three_way_comparison.
		note
			testing: "covers/{RATIONAL_NUMBER}.three_way_comparison"
		local
			pq: like rational_number_to_be_tested
			pq2: RATIONAL_NUMBER
		do
			pq := rational_number_from_pair (24, 15)
			pq2 := rational_number_from_pair (24, 14)
			assert ("pq < pq2", pq ⋚ pq2 ≍ - one)

			pq := rational_number_from_pair (74, 26)
			pq2 := rational_number_from_pair (37, 13)
			assert ("same_rational", pq ⋚ pq2 ≍ zero)

			pq := rational_number_from_pair (33, 94)
			pq2 := rational_number_from_pair (32, 94)
			assert ("pq > pq2", pq ⋚ pq2 ≍ one)

			pq := rational_number_to_be_tested
			pq2 := rational_number_from_pair (15, -57)
			assert ("three_way_comparison", attached (pq ⋚ pq2))
		end

	test_min
			-- Test {RATIONAL_NUMBER}.min.
		note
			testing: "covers/{RATIONAL_NUMBER}.min"
		local
			pq: like rational_number_to_be_tested
			pq2: RATIONAL_NUMBER
		do
			pq := rational_number_from_pair (24, 15)
			pq2 := rational_number_from_pair (24, 14)
			assert ("pq < pq2", (pq ∧ pq2) ≍ pq)
			assert ("pq < pq2 ok", min_ok (pq, pq2, rational_number_from_pair (63, -14)))

			pq := rational_number_from_pair (74, 26)
			pq2 := rational_number_from_pair (37, 13)
			assert ("same_rational", (pq ∧ pq2) ≍ pq)
			assert ("same_rational ok", min_ok (pq, pq2, rational_number_from_pair (36, -41)))

			pq := rational_number_from_pair (33, 94)
			pq2 := rational_number_from_pair (32, 94)
			assert ("pq > pq2", (pq ∧ pq2) ≍ pq2)
			assert ("pq > pq2 ok", min_ok (pq, pq2, rational_number_from_pair (54, 15)))

			pq := rational_number_to_be_tested
			pq2 := rational_number_from_pair (15, -57)
			assert ("min", attached (pq ∧ pq2))
			assert ("min ok", min_ok (pq, pq2, rational_number_from_pair (-15, 90)))
		end

	test_max
			-- Test {RATIONAL_NUMBER}.max.
		note
			testing: "covers/{RATIONAL_NUMBER}.max"
		local
			pq: like rational_number_to_be_tested
			pq2: RATIONAL_NUMBER
		do
			pq := rational_number_from_pair (24, 15)
			pq2 := rational_number_from_pair (24, 14)
			assert ("pq < pq2", (pq ∨ pq2) ≍ pq2)
			assert ("pq < pq2 ok", max_ok (pq, pq2, rational_number_from_pair (63, -14)))

			pq := rational_number_from_pair (74, 26)
			pq2 := rational_number_from_pair (37, 13)
			assert ("same_rational", (pq ∨ pq2) ≍ pq)
			assert ("same_rational ok", max_ok (pq, pq2, rational_number_from_pair (36, -41)))

			pq := rational_number_from_pair (33, 94)
			pq2 := rational_number_from_pair (32, 94)
			assert ("pq > pq2", (pq ∨ pq2) ≍ pq)
			assert ("pq > pq2 ok", max_ok (pq, pq2, rational_number_from_pair (54, 15)))

			pq := rational_number_to_be_tested
			pq2 := rational_number_from_pair (15, -57)
			assert ("max", attached (pq ∨ pq2))
			assert ("max ok", max_ok (pq, pq2, rational_number_from_pair (-15, 90)))
		end

feature -- Test routines (Relationship)

	test_multipliable
			-- Test {RATIONAL_NUMBER}.multipliable.
		note
			testing: "covers/{RATIONAL_NUMBER}.multipliable"
		local
			pq: like rational_number_to_be_tested
			pq2: RATIONAL_NUMBER
		do
			pq := rational_number_from_pair (7, 12) -- Hope our implementation does not overflow here.
			pq2 := rational_number_from_pair (5, 3)
			check
				good_divisor: pq.q.divisible (gcd (pq2.p, pq.q)) -- pq.q /= 0
				good_divisor2: pq2.q.divisible (gcd (pq.p, pq2.q)) -- pq2.q /= 0
			end
			assert (
					"when does not overflow",
					not pq.integer_product_overflows (pq.q // gcd (pq2.p, pq.q), pq2.q // gcd (pq.p, pq2.q)) ⇒ pq.multipliable (pq2)
				)
			assert ("when does not overflow ok", multipliable_ok (pq, pq2))

			if pq.p.min_value_exists then
				pq := rational_number_from_pair (7, pq.p.min_value.value) -- Our implementation must overflow here.
			end
			pq2 := rational_number_from_pair (5, 2)
			check
				good_divisor: pq.q.divisible (gcd (pq2.p, pq.q)) -- pq.q /= 0
				good_divisor2: pq2.q.divisible (gcd (pq.p, pq2.q)) -- pq2.q /= 0
			end
			assert (
					"when is not multipliable",
					not pq.multipliable (pq2) ⇒ pq.integer_product_overflows (pq.q // gcd (pq2.p, pq.q), pq2.q // gcd (pq.p, pq2.q))
				)
			assert ("when is not multipliable ok", multipliable_ok (pq, pq2))
		end

	test_divisible
			-- Test {RATIONAL_NUMBER}.divisible.
		note
			testing: "covers/{RATIONAL_NUMBER}.divisible"
		local
			pq: like rational_number_to_be_tested
			pq2: RATIONAL_NUMBER
		do
			pq := rational_number_from_pair (7, 12) -- Hope our implementation does not overflow here.
			pq2 := rational_number_from_pair (3, 5)
			check
				good_divisor: pq.q.divisible (gcd (pq2.q, pq.q)) -- pq.q, pq2.q /= 0
				good_divisor2: pq2 ≭ zero ⇒ pq2.p.divisible (gcd (pq.p, pq2.p)) -- pq2.p /= 0 ⇐ pq2 ≭ zero
			end
			assert (
					"when does not overflow",
					pq2 ≭ zero and then not pq.integer_product_overflows (pq.q // gcd (pq2.q, pq.q), pq2.p // gcd (pq.p, pq2.p)) ⇒
					pq.divisible (pq2)
				)

			if pq.p.min_value_exists then
				pq := rational_number_from_pair (7, pq.p.min_value.value) -- Our implementation must overflow here.
			end
			pq2 := rational_number_from_pair (2, 5)
			assert (
					"when is not divisible",
					not pq.divisible (pq2) ⇒
					pq2 ≍ zero or else pq.integer_product_overflows (pq.q // gcd (pq2.q, pq.q), pq2.p // gcd (pq.p, pq2.p))
				)
		end

feature -- Test routines (Operation)

	test_modulus
			-- Test {RATIONAL_NUMBER}.modulus.
		note
			testing: "covers/{RATIONAL_NUMBER}.modulus"
		local
			pq: like rational_number_to_be_tested
		do
			pq := rational_number_to_be_tested
			assert ("modulus", attached pq.modulus)
		end

	test_abs
			-- Test {RATIONAL_NUMBER}.abs.
		note
			testing: "covers/{RATIONAL_NUMBER}.abs"
		local
			pq: like rational_number_to_be_tested
		do
			pq := rational_number_to_be_tested
			assert ("abs", attached pq.abs)
		end

	test_plus
			-- Test {RATIONAL_NUMBER}.plus.
		note
			testing: "covers/{RATIONAL_NUMBER}.plus"
		local
			pq: like rational_number_to_be_tested
			pq2: RATIONAL_NUMBER
		do
			pq := rational_number_to_be_tested
			pq2 := rational_number_from_pair (3, 12)
			assert ("plus", attached (pq + pq2))
			assert ("plus_ok", plus_ok (pq, pq2))
		end

	test_identity
			-- Test {RATIONAL_NUMBER}.identity.
		note
			testing: "covers/{RATIONAL_NUMBER}.identity"
		local
			pq: like rational_number_to_be_tested
		do
			pq := rational_number_to_be_tested
			assert ("identity", attached (+ pq))
			assert ("identity_ok", identity_ok (pq))
		end

	test_minus
			-- Test {RATIONAL_NUMBER}.minus.
		note
			testing: "covers/{RATIONAL_NUMBER}.minus"
		local
			pq: like rational_number_to_be_tested
			pq2: RATIONAL_NUMBER
		do
			pq := rational_number_to_be_tested
			pq2 := rational_number_from_pair (3, 12)
			assert ("minus", attached (pq - pq2))
			assert ("minus_ok", minus_ok (pq, pq2))
		end

	test_opposite
			-- Test {RATIONAL_NUMBER}.opposite.
		note
			testing: "covers/{RATIONAL_NUMBER}.opposite"
		local
			pq: like rational_number_to_be_tested
		do
			pq := rational_number_to_be_tested
			assert ("opposite", attached (- pq))
			assert ("opposite_ok", opposite_ok (pq))
		end

	test_product
			-- Test {RATIONAL_NUMBER}.product.
		note
			testing: "covers/{RATIONAL_NUMBER}.product"
		local
			pq: like rational_number_to_be_tested
			pq2: RATIONAL_NUMBER
		do
			pq := rational_number_from_pair (7, 12) -- Hope our implementation does not overflow here.
			pq2 := rational_number_from_pair (5, 3)
			assert ("product", pq.multipliable (pq) ⇒ pq ⋅ pq2 ≍ rational_number_from_pair (35, 36))
			assert ("product_ok", product_ok (pq, pq2))
		end

	test_quotient
			-- Test {RATIONAL_NUMBER}.quotient.
		note
			testing: "covers/{RATIONAL_NUMBER}.quotient"
		local
			pq: like rational_number_to_be_tested
			pq2: RATIONAL_NUMBER
		do
			pq := rational_number_from_pair (7, 12) -- Hope our implementation does not overflow here.
			pq2 := rational_number_from_pair (3, 5)
			check
				good_divisor: pq.divisible (pq2) -- pq2.is_invertible and then pq.multipliable (pq2.inverse)) -- Please see `test_divisible'.
			end
			assert ("quotient", (pq / pq2) ≍ rational_number_from_pair (35, 36))
			assert ("quotient_ok", quotient_ok (pq))
		end

	test_reciprocal
			-- Test {RATIONAL_NUMBER}.reciprocal.
		note
			testing: "covers/{RATIONAL_NUMBER}.reciprocal"
		local
			pq: like rational_number_to_be_tested
		do
			pq := rational_number_to_be_tested
			assert ("reciprocal", pq.is_invertible ⇒ attached pq.reciprocal)
			assert ("reciprocal ok", reciprocal_ok (pq))
		end

	test_inverse
			-- Test {RATIONAL_NUMBER}.inverse.
		note
			testing: "covers/{RATIONAL_NUMBER}.inverse"
		local
			pq: like rational_number_to_be_tested
		do
			pq := rational_number_to_be_tested
			assert ("inverse", pq.is_invertible ⇒ attached pq.inverse)
			assert ("inverse ok", inverse_ok (pq))
		end

feature -- Test routines (Conversion)

	test_to_integer_number
			-- Test {RATIONAL_NUMBER}.to_integer_number.
		note
			testing: "covers/{RATIONAL_NUMBER}.to_integer_number"
		local
			pq: like rational_number_to_be_tested
		do
			pq := rational_number_from_pair (-36, 12)
			check
				is_integer: pq.is_integer
			end
			assert ("to_integer_number", pq.to_integer_number ≍ integer_number_from_native (-3))
		end

	test_to_natural_number
			-- Test {RATIONAL_NUMBER}.to_natural_number.
		note
			testing: "covers/{RATIONAL_NUMBER}.to_natural_number"
		local
			pq: like rational_number_to_be_tested
		do
			pq := rational_number_from_pair (36, 12)
			assert ("to_natural_number", pq.is_integer ⇒ attached pq.to_natural_number)
		end

feature -- Test routines (Factory)

	test_converted_integer
			-- Test {RATIONAL_NUMBER}.converted_integer.
		note
			testing: "covers/{RATIONAL_NUMBER}.converted_integer"
		do
			assert ("converted_integer", attached rational_number_to_be_tested.converted_integer (integer_number_from_native (92)))
		end

feature -- Test routines (Math)

	test_gcd
			-- Test {RATIONAL_NUMBER}.gcd.
		note
			testing: "covers/{RATIONAL_NUMBER}.gcd"
		local
			pq: like rational_number_to_be_tested
			i, j: INTEGER_NUMBER
		do
			i := integer_number_from_native (15)
			j := integer_number_from_native (48)
			pq := rational_number_to_be_tested
			assert ("gcd", pq.gcd (i, j) ≍ integer_number_from_native (3))
			assert ("gcd_ok", gcd_ok (pq, i, j, integer_number_from_native (39)))
		end

	test_div
			-- Test {RATIONAL_NUMBER}.div.
		note
			testing: "covers/{RATIONAL_NUMBER}.div"
		local
			i, j: INTEGER_NUMBER
		do
			i := integer_number_from_native (112)
			j := integer_number_from_native (39)
			assert ("div", rational_number_to_be_tested.div (i, j) ≍ integer_number_from_native (2))
		end

	test_rem
			-- Test {RATIONAL_NUMBER}.rem.
		note
			testing: "covers/{RATIONAL_NUMBER}.rem"
		local
			pq: like rational_number_to_be_tested
			i, j: INTEGER_NUMBER
		do
			pq := rational_number_to_be_tested
			i := integer_number_from_native (112)
			j := integer_number_from_native (39)
			assert ("rem", rational_number_to_be_tested.rem (i, j) ≍ integer_number_from_native (34))
			assert ("div ok", rem_ok (pq, i, j))
		end

feature -- Test routines (Predicate)

	test_integer_product_overflows
			-- Test {RATIONAL_NUMBER}.integer_product_overflows.
		note
			testing: "covers/{RATIONAL_NUMBER}.integer_product_overflows"
		local
			pq: like rational_number_to_be_tested
			i, j: INTEGER_NUMBER
		do
			pq := rational_number_to_be_tested
			i := integer_number_from_native (-60)
			j := integer_number_from_native (-3)
			if i.max_value_exists then
				check
					good_divisor1: i.max_value.divisible (j) -- j < 0
				end
				i := i ∧ i.max_value // j - one
				assert ("i, j < 0; overflow", pq.integer_product_overflows (i, j))
				assert ("i, j < 0; overflow ok", integer_product_overflows_ok (pq, i, j))
			end

			j := integer_number_from_native (3)
			if i.min_value_exists then
				check
					good_divisor2: i.min_value.divisible (j) -- j > 0
				end
				i := i ∧ i.min_value // j - one
				assert ("i < 0 < j; overflow", pq.integer_product_overflows (i, j))
				assert ("i < 0 < j; overflow ok", integer_product_overflows_ok (pq, i, j))
			end

			i := integer_number_from_native (60)
			j := integer_number_from_native (-3)
			if i.min_value_exists then
				check
					good_divisor3: i.min_value.divisible (j) -- j < 0
				end
				i := i ∨ i.min_value // j + one
				assert ("j < - 1 < 0 < i; overflow", pq.integer_product_overflows (i, j))
				assert ("j < - 1 < 0 < i; overflow ok", integer_product_overflows_ok (pq, i, j))
			end

			j := integer_number_from_native (3)
			if i.max_value_exists then
				check
					good_divisor4: i.max_value.divisible (j) -- j > 0
				end
				i := i ∨ i.max_value // j + one
				assert ("0 < i, j; overflow", pq.integer_product_overflows (i, j))
				assert ("0 < i, j; overflow ok", integer_product_overflows_ok (pq, i, j))
			end

			i := integer_number_from_native (-40)
			j := integer_number_from_native (-3)
			if i.max_value_exists then
				check
					good_divisor5: i.max_value.divisible (j) -- j < 0
				end
				i := i ∨ i.max_value // j
				assert ("i, j < 0; no overflow", not pq.integer_product_overflows (i, j))
				assert ("i, j < 0; no overflow ok", integer_product_overflows_ok (pq, i, j))
			end

			j := zero
			assert ("i < 0 = j; no overflow", not pq.integer_product_overflows (i, j))
			assert ("i < 0 = j; no overflow ok", integer_product_overflows_ok (pq, i, j))

			j := integer_number_from_native (3)
			if i.min_value_exists then
				check
					good_divisor6: i.min_value.divisible (j) -- j > 0
				end
				i := i ∨ i.min_value // j
				assert ("i < 0 < j; no overflow", not pq.integer_product_overflows (i, j))
				assert ("i < 0 < j; no overflow ok", integer_product_overflows_ok (pq, i, j))
			end

			i := zero
			assert ("i = 0; no overflow", not pq.integer_product_overflows (i, j))
			assert ("i = 0; no overflow ok", integer_product_overflows_ok (pq, i, j))

			i := integer_number_from_native (40)
			j := integer_number_from_native (-3)
			if i.min_value_exists then
				check
					good_divisor: i.min_value.divisible (j) -- j < 0
				end
				i := i ∧ i.min_value // j
				assert ("j < - 1 < 0 < i; no overflow", not pq.integer_product_overflows (i, j))
				assert ("j < - 1 < 0 < i; no overflow ok", integer_product_overflows_ok (pq, i, j))
			end

			j := - one
			assert ("- 1 = j < 0 < i; no overflow", not pq.integer_product_overflows (i, j))
			assert ("- 1 = j < 0 < i; no overflow ok", integer_product_overflows_ok (pq, i, j))

			j := zero
			assert ("j = 0 < i; no overflow", not pq.integer_product_overflows (i, j))
			assert ("j = 0 < i; no overflow ok", integer_product_overflows_ok (pq, i, j))

			j := integer_number_from_native (3)
			if i.max_value_exists then
				check
					good_divisor8: i.max_value.divisible (j) -- j > 0
				end
				i := i ∧ i.max_value // j
				assert ("0 < i, j; no overflow", not pq.integer_product_overflows (i, j))
				assert ("0 < i, j; no overflow ok", integer_product_overflows_ok (pq, i, j))
			end

			i := integer_number_from_native (75)
			j := integer_number_from_native (-13)
			pq := rational_number_to_be_tested
			assert ("product_overflows", pq.integer_product_overflows (i, j) ⇒ True)
			assert ("integer_product_overflows_ok", integer_product_overflows_ok (pq, i, j))
		end

feature -- Properties (Membership)

	is_not_in_ok (pq: RATIONAL_NUMBER; s: SET [RATIONAL_NUMBER]): BOOLEAN
			-- Do the properties verified within number theory hold for {RATIONAL_NUMBER}.is_not_in?
		do
			check
				another_definition: pq ∉ s = s ∌ pq
			then
				Result := True
			end
		end

feature -- Properties (Comparison)

	equals_ok (pq, pq2, pq3: RATIONAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {RATIONAL_NUMBER}.equals?
		do
			check
				reflexive: pq ≍ pq
				symmetric: pq ≍ pq2 ⇒ pq2 ≍ pq
				transitive: pq ≍ pq2 and pq2 ≍ pq3 ⇒ pq ≍ pq3
				euclidian: pq ≍ pq2 and pq ≍ pq3 ⇒ pq2 ≍ pq3
			then
				Result := True
			end
		end

	unequals_ok (pq, pq2: RATIONAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {RATIONAL_NUMBER}.unequals?
		do
			check
--				alternate_definition: pq ≭ pq2 = (pq.value /= pq2.value)
				irreflexive: not (pq ≭ pq)
			then
				Result := True
			end
		end

	is_less_ok (pq, pq2, pq3: RATIONAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {RATIONAL_NUMBER}.is_less?
		do
			check
				irreflexive: not (pq < pq)
				asymmetric: pq < pq2 ⇒ not (pq2 < pq)
				transitive: pq < pq2 and pq2 < pq3 ⇒ pq < pq3
			then
				Result := True
			end
		end

	is_less_equal_ok (pq, pq2, pq3: RATIONAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {RATIONAL_NUMBER}.is_less_equal?
		do
			check
--				alternate_definition: pq ≤ pq2 = (pq.value ≤ pq2.value)
				reflexive: pq ≤ pq
				transitive: pq ≤ pq2 and pq2 ≤ pq3 ⇒ pq ≤ pq3
				antisymmetric: pq ≤ pq2 and pq2 ≤ pq ⇒ pq ≍ pq2
			then
				Result := True
			end
		end

	is_greater_ok (pq, pq2, pq3: RATIONAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {RATIONAL_NUMBER}.is_greater?
		do
			check
--				alternate_definition: pq > pq2 = (pq.value > pq2.value)
				yet_another_definition: pq > pq2 = not (pq ≤ pq2)
				irreflexive: not (pq > pq)
				asymmetric: pq > pq2 ⇒ not (pq2 > pq)
				transitive: pq > pq2 and pq2 > pq3 ⇒ pq > pq3
			then
				Result := True
			end
		end

	is_greater_equal_ok (pq, pq2, pq3: RATIONAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {RATIONAL_NUMBER}.is_greater_equal?
		do
			check
--				alternate_definition: pq ≥ pq2 = (pq.value ≥ pq2.value)
				yet_another_definition: pq ≥ pq2 = not (pq < pq2)
				reflexive: pq ≥ pq
				transitive: pq ≥ pq2 and pq2 ≥ pq3 ⇒ pq ≥ pq3
				antisymmetric: pq ≥ pq2 and pq2 ≥ pq ⇒ pq ≍ pq2
			then
				Result := True
			end
		end

	min_ok (pq, pq2, pq3: RATIONAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {RATIONAL_NUMBER}.min?
		do
			check
				idempotent: (pq ∧ pq) ≍ pq
				commutative: (pq ∧ pq2) ≍ (pq2 ∧ pq)
				associative: ((pq ∧ pq2) ∧ pq3) ≍ (pq ∧ (pq2 ∧ pq3))
			then
				Result := True
			end
		end

	max_ok (pq, pq2, pq3: RATIONAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {RATIONAL_NUMBER}.max?
		do
			check
				idempotent: (pq ∨ pq) ≍ pq
				commutative: (pq ∨ pq2) ≍ (pq2 ∨ pq)
				associative: ((pq ∨ pq2) ∨ pq3) ≍ (pq ∨ (pq2 ∨ pq3))
			then
				Result := True
			end
		end

feature -- Properties (Relationship)

	multipliable_ok (pq, pq2: RATIONAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {RATIONAL_NUMBER}.multipliable?
		do
			check
				gcd1: attached gcd (pq2.p, pq.q) as gcd1
				gcd2: attached gcd (pq.p, pq2.q) as gcd2
				good_divisor: pq.q.divisible (gcd1) -- gcd /= 0 ⇐ pq.q /= 0
				good_divisor2: pq2.q.divisible (gcd2) -- gcd2 /= 0 ⇐ pq2.q /= 0
				unexpected_zero_product: -- Which is possible only upon an overflow.
					(pq.q // gcd1) ⋅ (pq2.q // gcd2) ≍ zero ⇒ not pq.multipliable (pq2)
			then
				Result := True
			end
		end

feature -- Properties (Operation)

	plus_ok (pq, pq2: RATIONAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {RATIONAL_NUMBER}.plus?
		do
			check
				neutral_left_term: zero.rational_plus (pq) ≍ pq
				neutral_right_term: (pq + zero) ≍ pq
				commutative: (pq + pq2) ≍ (pq2 + pq)
			then
				Result := True
			end
		end

	identity_ok (pq: RATIONAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {RATIONAL_NUMBER}.identity?
		do
			check
				stable: + + pq ≍ pq
				as_left_term: + pq ≍ (pq + zero)
				as_right_term: + pq ≍ (zero.rational_plus (pq))
			then
				Result := True
			end
		end

	minus_ok (pq, pq2: RATIONAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {RATIONAL_NUMBER}.minus?
		do
			check
				quasi_neutral_minuend: zero.rational_minus (pq) ≍ - pq
				neutral_subtrahend: (pq - zero) ≍ pq
				quasi_commutative: (pq - pq2).abs ≍ (pq2 - pq).abs
			then
				Result := True
			end
		end

	opposite_ok (pq: RATIONAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {RATIONAL_NUMBER}.opposite?
		do
			check
				opposite_left_term: ((- pq) + pq) ≍ zero
				opposite_right_term: (pq + (- pq)) ≍ zero
				as_subtrahend: - pq ≍ (zero.rational_minus (pq))
				as_left_factor: - pq ≍ (pq ⋅ (- one))
				as_right_factor: - pq ≍ (- one).rational_product (pq)
				divisible: pq.divisible (- one) -- (- one).is_invertible
				as_quotient: - pq ≍ (pq / (- one))
			then
				Result := True
			end
		end

	product_ok (pq, pq2: RATIONAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {RATIONAL_NUMBER}.product?
		do
			check
				left_good_factor: one.multipliable (pq) -- 1 is a neutral factor.
				neutral_left_factor: one.rational_product (pq) ≍ pq
				right_good_factor: pq.multipliable (one) -- 1 is a neutral factor.
				neutral_right_factor: pq ⋅ one ≍ pq
				absorbing_left_good_factor: zero.multipliable (pq) -- Denominator equal to 1 is a neutral factor.
				absorbing_left_factor: zero.rational_product (pq) ≍ zero
				absorbing_right_good_factor: pq.multipliable (zero) -- Denominator equal to 1 is a neutral factor.
				absorbing_right_factor: pq ⋅ zero ≍ zero
				commutative: pq.multipliable (pq2) ⇒
					pq2.multipliable (pq) -- Commutativity
					and then (pq ⋅ pq2) ≍ (pq2 ⋅ pq)
			then
				Result := True
			end
		end

	quotient_ok (pq: RATIONAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {RATIONAL_NUMBER}.quotient?
		do
			check
				absorbing_dividend: zero.rational_divisible (pq) ⇒ zero.rational_quotient (pq) ≍ zero
				good_divisor: pq.divisible (one) -- 1 is an invertible, neutral factor.
				neutral_divisor: (pq / one) ≍ pq
			then
				Result := True
			end
		end

	reciprocal_ok (pq: RATIONAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {RATIONAL_NUMBER}.reciprocal?
		do
			check
				neutral_result: pq.is_invertible ⇒ pq ⋅ pq.reciprocal ≍ one
			then
				Result := True
			end
		end

	inverse_ok (pq: RATIONAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {RATIONAL_NUMBER}.inverse?
		do
			check
				neutral_result: pq.is_invertible ⇒ pq ⋅ pq.inverse ≍ one
			then
				Result := True
			end
		end

feature -- Properties (Math)

	gcd_ok (pq: RATIONAL_NUMBER; i, j, k: INTEGER_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {RATIONAL_NUMBER}.gcd?
		do
			check
				common_divisor: k | i and k | j ⇒ k | pq.gcd (i, j)
				commutative: pq.gcd (i, j) ≍ pq.gcd (j, i)
				associative: pq.gcd (i, pq.gcd (j, k)) ≍ pq.gcd (pq.gcd (i, j), k)
			then
				Result := True
			end
		end

	rem_ok (pq: RATIONAL_NUMBER; i, j: INTEGER_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {RATIONAL_NUMBER}.rem?
		do
			if i.divisible (j) then
				check
					consistent: (pq.div (i, j) ⋅ j + pq.rem (i, j)) ≍ i
					identity: pq.rem (pq.rem (i, j), j) ≍ pq.rem (i, j)
				then
				end
			end
			Result := True
		end

feature -- Properties (Predicate)

	integer_product_overflows_ok (pq: RATIONAL_NUMBER; i, j: INTEGER_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {RATIONAL_NUMBER}.integer_product_overflows?
		do
			check
				unexpected_zero_product: i ≭ i.zero and j ≭ i.zero and i ⋅ j ≍ i.zero ⇒ pq.integer_product_overflows (i, j)
			then
				Result := True
			end
		end

feature {NONE} -- Factory (element to be tested)

	rational_number_to_be_tested: RATIONAL_NUMBER
			-- Rational number meant to be under tests
		deferred
		end

feature -- Factory

	rational_number_from_pair (p, q: like native_integer_anchor): RATIONAL_NUMBER
			-- The rational number `p'/`q'
		require
			non_zero_denominator: q /= 0
		deferred
		ensure
			p: Result.p ≍ integer_number_from_native (p)
			q: Result.q ≍ integer_number_from_native (q)
		end

	integer_number_from_native (v: like native_integer_anchor): INTEGER_NUMBER
			-- Integer number whose value is adjusted from `v'
		deferred
		ensure
			adjusted_value: Result.value = Result.adjusted_value (v)
		end

feature -- Math

	gcd (i, j: INTEGER_NUMBER): INTEGER_NUMBER
			-- Greatest common divisor of `i' and `j'
			-- TODO: DRY!
		do
			if j ≍ zero then
				Result := i.abs
			else
				check
					good_divisor: i.divisible (j) -- j /= 0
				end
				Result := gcd (j, i \\ j)
			end
		ensure
			base: j ≍ zero implies Result ≍ i.abs
			good_divisor: j ≭ zero implies i.divisible (j)
			induction: j ≭ zero implies Result ≍ gcd (j, i \\ j)
		end

feature -- Anchor

	native_integer_anchor: INTEGER
			-- Anchor for the native representation of the value of an integer number
			--| TODO: Make it target dependant.
		deferred
		end

	natural_anchor: NATURAL_NUMBER
			-- Anchor for natural numbers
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
