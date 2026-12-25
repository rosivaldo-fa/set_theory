note
	description: "Test suite for {INTEGER_NUMBER}"
	author: "Rosivaldo F Alves"
	date: "$Date$"
	revision: "$Revision$"
	testing: "type/manual"

deferred class
	INTEGER_NUMBER_TESTS

inherit
	RATIONAL_NUMBER_TESTS
		rename
			test_is_in as test_rational_is_in,
			test_is_not_in as test_rational_is_not_in,
			test_equals as test_rational_equals,
			test_unequals as test_rational_unequals,
			test_is_less as test_rational_is_less,
			test_is_less_equal as test_rational_is_less_equal,
			test_is_greater as test_rational_is_greater,
			test_is_greater_equal as test_rational_is_greater_equal,
			test_three_way_comparison as test_rational_three_way_comparison,
			test_min as test_rational_min,
			test_max as test_rational_max,
			test_divisible as test_rational_divisible,
			test_modulus as test_rational_modulus,
			test_abs as test_rational_abs,
			test_plus as test_rational_plus,
			test_identity as test_rational_identity,
			test_minus as test_rational_minus,
			test_opposite as test_rational_opposite,
			test_product as test_rational_product,
			test_quotient as test_rational_quotient,
			test_to_integer_number as test_identity,
			rational_number_to_be_tested as integer_number_to_be_tested,
			is_not_in_ok as rational_is_not_in_ok,
			equals_ok as rational_equals_ok,
			unequals_ok as rational_unequals_ok,
			is_less_ok as rational_is_less_ok,
			is_less_equal_ok as rational_is_less_equal_ok,
			is_greater_ok as rational_is_greater_ok,
			is_greater_equal_ok as rational_is_greater_equal_ok,
			min_ok as rational_min_ok,
			max_ok as rational_max_ok,
			plus_ok as rational_plus_ok,
			identity_ok as rational_identity_ok,
			minus_ok as rational_minus_ok,
			opposite_ok as rational_opposite_ok,
			product_ok as rational_product_ok
		redefine
			test_all,
			test_sign,
			test_is_integer,
			test_is_natural,
			test_rational_is_less,
			test_rational_is_less_equal,
			test_rational_is_greater,
			test_rational_is_greater_equal,
			test_rational_three_way_comparison,
			test_rational_min,
			test_rational_max,
			test_multipliable,
			test_is_invertible,
			test_identity,
			test_rational_product,
			test_rational_divisible,
			test_rational_quotient,
			test_to_natural_number
		end

feature -- Test routines (All)

	test_all
			-- Test every routine of {INTEGER_NUMBER}.
		note
			testing: "covers/{INTEGER_NUMBER}"
		do
			Precursor {RATIONAL_NUMBER_TESTS}
			test_value
			test_is_in
			test_is_not_in
			test_sign
			test_zero
			test_one
			test_is_natural
			test_equals
			test_unequals
			test_is_less
			test_is_less_equal
			test_is_greater
			test_is_greater_equal
			test_three_way_comparison
			test_min
			test_max
			test_divisible
			test_divides
			test_modulus
			test_abs
			test_plus
			test_identity
			test_minus
			test_opposite
			test_product
			test_quotient
			test_integer_quotient
			test_integer_remainder
			test_to_natural_number
		end

feature -- Test routines (Primitive)

	test_value
			-- Test {INTEGER_NUMBER}.value.
		note
			testing: "covers/{INTEGER_NUMBER}.value"
		do
			assert ("value", attached integer_number_to_be_tested.value)
		end

feature -- Test routines (Membership)

	test_is_in
			-- Test {INTEGER_NUMBER}.is_in.
		note
			testing: "covers/{INTEGER_NUMBER}.is_in"
		local
			i: like integer_number_to_be_tested
			s: SET [INTEGER_NUMBER]
		do
			i := integer_number_to_be_tested
			create {EFFECTIVE_SET [INTEGER_NUMBER]} s
			s := s.extended (i, create {REFERENCE_EQUALITY [INTEGER_NUMBER]})
			assert ("i ∈ s", i ∈ s)

			s := s / i
			assert ("not (i ∈ s)", not (i ∈ s))
		end

	test_is_not_in
			-- Test {INTEGER_NUMBER}.is_not_in.
		note
			testing: "covers/{INTEGER_NUMBER}.is_not_in"
		local
			i: like integer_number_to_be_tested
			s: SET [INTEGER_NUMBER]
		do
			i := integer_number_to_be_tested
			create {EFFECTIVE_SET [INTEGER_NUMBER]} s
			assert ("i ∉ s", i ∉ s)
			assert ("i ∉ s ok", is_not_in_ok (i, s))

			s := s.extended (i, create {REFERENCE_EQUALITY [INTEGER_NUMBER]})
			assert ("not (i ∉ s)", not (i ∉ s))
			assert ("not (i ∉ s) ok", is_not_in_ok (i, s))
		end

feature -- Test routines (Access)

	test_sign
			-- <Precursor>
			-- Test {INTEGER_NUMBER}.sign.
		note
			testing: "covers/{RATIONAL_NUMBER}.sign"
			testing: "covers/{INTEGER_NUMBER}.sign"
		local
			i: like integer_number_to_be_tested
		do
			i := integer_number_from_native (-5)
			assert ("negative", i.sign ≍ - one)

			i := Zero
			assert ("unchanged zero", (- i).sign ≍ zero)
			assert ("just zero", i.sign ≍ zero)

			i := integer_number_from_native (23)
			assert ("positive", i.sign ≍ one)

			assert ("sign", attached integer_number_to_be_tested.sign)
		end

feature -- Test routines (Quality)

	test_is_invertible
			-- <Precursor>
			-- Test {INTEGER_NUMBER}.is_invertible.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_invertible"
			testing: "covers/{INTEGER_NUMBER}.is_invertible"
		local
			i: like integer_number_to_be_tested
		do
			i := integer_number_from_native (4)
			assert ("i.is_invertible", i.is_invertible)

			i := integer_number_from_native (0)
			assert ("not i.is_invertible", not i.is_invertible)

			i := integer_number_to_be_tested
			assert ("is_invertible", i.is_invertible ⇒ True)
		end

	test_is_integer
			-- <Precursor>
			-- Test {INTEGER_NUMBER}.is_integer.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_integer"
			testing: "covers/{INTEGER_NUMBER}.is_integer"
		do
			assert ("is_integer", integer_number_to_be_tested.is_integer)
		end

	test_is_natural
			-- Test {INTEGER_NUMBER}.is_natural.
		note
			testing: "covers/{INTEGER_NUMBER}.is_natural"
		local
			i: like integer_number_to_be_tested
		do
			i := integer_number_from_native (-30)
			assert ("not i.is_natural", not i.is_natural)

			i := integer_number_from_native (43)
			assert ("i.is_natural", i.is_natural)

			i := integer_number_to_be_tested
			assert ("is_natural", i.is_natural ⇒ True)
		end

feature -- Test routines (Comparison)

	test_rational_is_less
			-- <Precursor>
			-- Test {INTEGER_NUMBER}.rational_is_less.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_less"
			testing: "covers/{INTEGER_NUMBER}.rational_is_less"
		local
			i: like integer_number_to_be_tested
			pq: RATIONAL_NUMBER
		do
			i := integer_number_from_native (-2)
			pq := rational_number_from_pair (24, 14)
			assert ("i < pq", i.rational_is_less (pq))
			assert ("i < pq ok", rational_is_less_ok (i, pq, rational_number_from_pair (63, -14)))

			i := integer_number_from_native (4)
			pq := rational_number_from_pair (24, 6)
			assert ("same_rational", not i.rational_is_less (pq))
			assert ("same_rational ok", rational_is_less_ok (i, pq, rational_number_from_pair (36, -41)))

			i := integer_number_from_native (5)
			pq := rational_number_from_pair (32, 94)
			assert ("i > pq", not i.rational_is_less (pq))
			assert ("i > pq ok", rational_is_less_ok (i, pq, rational_number_from_pair (54, 15)))

			i := integer_number_to_be_tested
			pq := rational_number_from_pair (15, -57)
			assert ("is_less", i.rational_is_less (pq) ⇒ True)
			assert ("is_less ok", rational_is_less_ok (i, pq, rational_number_from_pair (-15, 90)))
		end

	test_rational_is_less_equal
			-- <Precursor>
			-- Test {INTEGER_NUMBER}.rational_is_less_equal.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_less_equal"
			testing: "covers/{INTEGER_NUMBER}.rational_is_less_equal"
		local
			i: like integer_number_to_be_tested
			pq: RATIONAL_NUMBER
		do
			i := integer_number_from_native (1)
			pq := rational_number_from_pair (24, 14)
			assert ("i ≤ pq", i.rational_is_less_equal (pq))
			assert ("i ≤ pq ok", rational_is_less_equal_ok (i, pq, rational_number_from_pair (63, -14)))

			i := integer_number_from_native (3)
			pq := rational_number_from_pair (24, 8)
			assert ("same_rational", i.rational_is_less_equal (pq))
			assert ("same_rational ok", rational_is_less_equal_ok (i, pq, rational_number_from_pair (36, -41)))

			i := integer_number_from_native (3)
			pq := rational_number_from_pair (32, 94)
			assert ("i > pq", not i.rational_is_less_equal (pq))
			assert ("i > pq ok", rational_is_less_equal_ok (i, pq, rational_number_from_pair (54, 15)))

			i := integer_number_to_be_tested
			pq := rational_number_from_pair (15, -57)
			assert ("is_less_equal", i.rational_is_less_equal (pq) ⇒ True)
			assert ("is_less_equal ok", rational_is_less_equal_ok (i, pq, rational_number_from_pair (-15, 90)))
		end

	test_rational_is_greater
			-- <Precursor>
			-- Test {INTEGER_NUMBER}.rational_is_greater.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_greater"
			testing: "covers/{INTEGER_NUMBER}.rational_is_greater"
		local
			i: like integer_number_to_be_tested
			pq: RATIONAL_NUMBER
		do
			i := integer_number_from_native (5)
			pq := rational_number_from_pair (24, 6)
			assert ("i > pq", i.rational_is_greater (pq))
			assert ("i > pq ok", rational_is_greater_ok (i, pq, rational_number_from_pair (63, -14)))

			i := integer_number_from_native (4)
			pq := rational_number_from_pair (24, 6)
			assert ("same_rational", not i.rational_is_greater (pq))
			assert ("same_rational ok", rational_is_greater_ok (i, pq, rational_number_from_pair (36, -41)))

			i := integer_number_from_native (-2)
			pq := rational_number_from_pair (34, 94)
			assert ("i < pq", not i.rational_is_greater (pq))
			assert ("i < pq ok", rational_is_greater_ok (i, pq, rational_number_from_pair (54, 15)))

			i := integer_number_to_be_tested
			pq := rational_number_from_pair (15, -57)
			assert ("is_greater", i.rational_is_greater (pq) ⇒ True)
			assert ("is_greater ok", rational_is_greater_ok (i, pq, rational_number_from_pair (-15, 90)))
		end

	test_rational_is_greater_equal
			-- <Precursor>
			-- Test {INTEGER_NUMBER}.rational_is_greater_equal.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_greater_equal"
			testing: "covers/{INTEGER_NUMBER}.rational_is_greater_equal"
		local
			i: like integer_number_to_be_tested
			pq: RATIONAL_NUMBER
		do
			i := integer_number_from_native (5)
			pq := rational_number_from_pair (24, 6)
			assert ("i ≥ pq", i.rational_is_greater_equal (pq))
			assert ("i ≥ pq ok", rational_is_greater_equal_ok (i, pq, rational_number_from_pair (63, -14)))

			i := integer_number_from_native (4)
			pq := rational_number_from_pair (24, 6)
			assert ("same_rational", i.rational_is_greater_equal (pq))
			assert ("same_rational ok", rational_is_greater_equal_ok (i, pq, rational_number_from_pair (36, -41)))

			i := integer_number_from_native (-2)
			pq := rational_number_from_pair (34, 94)
			assert ("i < pq", not i.rational_is_greater_equal (pq))
			assert ("i < pq ok", rational_is_greater_equal_ok (i, pq, rational_number_from_pair (54, 15)))

			i := integer_number_to_be_tested
			pq := rational_number_from_pair (15, -57)
			assert ("is_greater_equal", i.rational_is_greater_equal (pq) ⇒ True)
			assert ("is_greater_equal ok", rational_is_greater_equal_ok (i, pq, rational_number_from_pair (-15, 90)))
		end

	test_rational_three_way_comparison
			-- <Precursor>
			-- Test {INTEGER_NUMBER}.rational_three_way_comparison.
		note
			testing: "covers/{RATIONAL_NUMBER}.three_way_comparison"
			testing: "covers/{INTEGER_NUMBER}.rational_three_way_comparison"
		local
			i: like integer_number_to_be_tested
			pq: RATIONAL_NUMBER
		do
			i := integer_number_from_native (2)
			pq := rational_number_from_pair (24, 6)
			assert ("i < pq", i.rational_three_way_comparison (pq) ≍ - one)

			i := integer_number_from_native (2)
			pq := rational_number_from_pair (24, 12)
			assert ("same_rational", i.rational_three_way_comparison (pq) ≍ zero)

			i := integer_number_from_native (1)
			pq := rational_number_from_pair (32, 94)
			assert ("i > pq", i.rational_three_way_comparison (pq) ≍ one)

			i := integer_number_to_be_tested
			pq := rational_number_from_pair (15, -57)
			assert ("three_way_comparison", attached i.rational_three_way_comparison (pq))
		end

	test_rational_min
			-- <Precursor>
			-- Test {INTEGER_NUMBER}.rational_min.
		note
			testing: "covers/{RATIONAL_NUMBER}.min"
			testing: "covers/{INTEGER_NUMBER}.rational_min"
		local
			i: like integer_number_to_be_tested
			pq: RATIONAL_NUMBER
		do
			i := integer_number_from_native (2)
			pq := rational_number_from_pair (24, 6)
			assert ("i < pq", i.rational_min (pq) ≍ i)
			assert ("i < pq ok", rational_min_ok (i, pq, rational_number_from_pair (63, -14)))

			i := integer_number_from_native (2)
			pq := rational_number_from_pair (24, 12)
			assert ("same_rational", i.rational_min (pq) ≍ i)
			assert ("same_rational ok", rational_min_ok (i, pq, rational_number_from_pair (36, -41)))

			i := integer_number_from_native (1)
			pq := rational_number_from_pair (32, 94)
			assert ("i > pq", i.rational_min (pq) ≍ pq)
			assert ("i > pq ok", rational_min_ok (i, pq, rational_number_from_pair (54, 15)))

			i := integer_number_to_be_tested
			pq := rational_number_from_pair (15, -57)
			assert ("min", attached i.rational_min (pq))
			assert ("min ok", rational_min_ok (i, pq, rational_number_from_pair (-15, 90)))
		end

	test_rational_max
			-- <Precursor>
			-- Test {INTEGER_NUMBER}.rational_max.
		note
			testing: "covers/{RATIONAL_NUMBER}.max"
			testing: "covers/{INTEGER_NUMBER}.rational_max"
		local
			i: like integer_number_to_be_tested
			pq: RATIONAL_NUMBER
		do
			i := integer_number_from_native (2)
			pq := rational_number_from_pair (24, 6)
			assert ("i < pq", i.rational_max (pq) ≍ pq)
			assert ("i < pq ok", rational_max_ok (i, pq, rational_number_from_pair (63, -14)))

			i := integer_number_from_native (2)
			pq := rational_number_from_pair (24, 12)
			assert ("same_rational", i.rational_max (pq) ≍ i)
			assert ("same_rational ok", rational_max_ok (i, pq, rational_number_from_pair (36, -41)))

			i := integer_number_from_native (1)
			pq := rational_number_from_pair (32, 94)
			assert ("i > pq", i.rational_max (pq) ≍ i)
			assert ("i > pq ok", rational_max_ok (i, pq, rational_number_from_pair (54, 15)))

			i := integer_number_to_be_tested
			pq := rational_number_from_pair (15, -57)
			assert ("max", attached i.rational_max (pq))
			assert ("max ok", rational_max_ok (i, pq, rational_number_from_pair (-15, 90)))
		end

	test_equals
			-- Test {INTEGER_NUMBER}.equals.
		note
			testing: "covers/{INTEGER_NUMBER}.equals"
		local
			i: like integer_number_to_be_tested
			j: INTEGER_NUMBER
		do
			i := integer_number_to_be_tested
			assert ("same entity", i ≍ i)
			assert ("same entity ok", equals_ok (i, i, i))

			j := integer_number_from_native (i.value)
			assert ("same_integer_number", i ≍ j)
			assert ("same_integer_number ok", equals_ok (i, j, integer_number_from_native (j.value)))

			j := i + one
			assert ("not (i ≍ j)", not (i ≍ j))
			assert ("not (i ≍ j) ok", equals_ok (i, j, integer_number_from_native (3)))
		end

	test_unequals
			-- Test {INTEGER_NUMBER}.unequals.
		note
			testing: "covers/{INTEGER_NUMBER}.unequals"
		local
			i: like integer_number_to_be_tested
			j: INTEGER_NUMBER
		do
			i := integer_number_to_be_tested
			assert ("same entity", not (i ≭ i))
			assert ("same entity ok", unequals_ok (i, i))

			j := integer_number_from_native (i.value)
			assert ("same_integer_number", not (i ≭ i))
			assert ("same_integer_number ok", unequals_ok (i, j))

			j := i + one
			assert ("i ≭ j", i ≭ j)
			assert ("i ≭ j ok", unequals_ok (i, j))
		end

	test_is_less
			-- Test {INTEGER_NUMBER}.is_less.
		note
			testing: "covers/{INTEGER_NUMBER}.is_less"
		local
			i: like integer_number_to_be_tested
			j: INTEGER_NUMBER
		do
			i := integer_number_to_be_tested
			j := i + one
			if i.value ≥ j.value then -- An overflow may cause this comparison to succeed
				i := i - one
				j := i + one
			end
			assert ("i < j", i < j)
			assert ("i < j ok", is_less_ok (i, j, integer_number_from_native (3)))

			j := integer_number_from_native (i.value)
			assert ("not (i < j)", not (i < j))
			assert ("not (i < j) ok", is_less_ok (i, j, integer_number_from_native (3)))

			j := i - one
			if i.value < j.value then -- An overflow may cause this comparison to succeed
				i := i + one
				j := i - one
			end
			assert ("again: not (i < j)", not (i < j))
			assert ("again: not (i < j) ok", is_less_ok (i, j, integer_number_from_native (3)))
		end

	test_is_less_equal
			-- Test {INTEGER_NUMBER}.is_less_equal.
		note
			testing: "covers/{INTEGER_NUMBER}.is_less_equal"
		local
			i: like integer_number_to_be_tested
			j: INTEGER_NUMBER
		do
			i := integer_number_to_be_tested
			j := integer_number_from_native (i.value)
			assert ("equal: i ≤ j", i ≤ j)
			assert ("equal: i ≤ j ok", is_less_equal_ok (i, j, integer_number_from_native (3)))

			j := i + one
			if j.value ≤ i.value then -- An overflow may cause this comparison to succeed
				i := i - one
				j := i + one
			end
			assert ("less: i ≤ j", i ≤ j)
			assert ("less: i ≤ j ok", is_less_equal_ok (i, j, integer_number_from_native (3)))

			j := i - one
			if j.value ≥ i.value then -- An overflow may cause this comparison to succeed
				i := i + one
				j := i - one
			end
			assert ("not (i ≤ j)", not (i ≤ j))
			assert ("not (i ≤ j) ok", is_less_equal_ok (i, j, integer_number_from_native (3)))
		end

	test_is_greater
			-- Test {INTEGER_NUMBER}.is_greater.
		note
			testing: "covers/{INTEGER_NUMBER}.is_greater"
		local
			i: like integer_number_to_be_tested
			j: INTEGER_NUMBER
		do
			i := integer_number_to_be_tested
			j := i - one
			if i.value ≤ j.value then -- An overflow may cause this comparison to succeed
				i := i + one
				j := i - one
			end
			assert ("i > j", i > j)
			assert ("i > j ok", is_greater_ok (i, j, integer_number_from_native (3)))

			j := integer_number_from_native (i.value)
			assert ("equal: not (i > j)", not (i > j))
			assert ("equal: not (i > j) ok", is_greater_ok (i, j, integer_number_from_native (3)))

			j := i + one
			if i.value ≥ j.value then -- An overflow may cause this comparison to succeed
				i := i - one
				j := i + one
			end
			assert ("less: not (i > j)", not (i > j))
			assert ("again: not (i > j) ok", is_greater_ok (i, j, integer_number_from_native (3)))
		end

	test_is_greater_equal
			-- Test {INTEGER_NUMBER}.is_greater_equal.
		note
			testing: "covers/{INTEGER_NUMBER}.is_greater_equal"
		local
			i: like integer_number_to_be_tested
			j: INTEGER_NUMBER
		do
			i := integer_number_to_be_tested
			j := integer_number_from_native (i.value)
			assert ("equal: i ≥ j", i ≥ j)
			assert ("equal: i ≥ j ok", is_greater_equal_ok (i, j, integer_number_from_native (3)))

			j := i - one
			if j.value ≥ i.value then -- An overflow may cause this comparison to succeed
				i := i + one
				j := i - one
			end
			assert ("greater: i ≥ j", i ≥ j)
			assert ("greater: i ≥ j ok", is_greater_equal_ok (i, j, integer_number_from_native (3)))

			j := i + one
			if j.value ≤ i.value then -- An overflow may cause this comparison to succeed
				i := i - one
				j := i + one
			end
			assert ("not (i ≥ j)", not (i ≥ j))
			assert ("not (i ≥ j) ok", is_greater_equal_ok (i, j, integer_number_from_native (3)))
		end

	test_three_way_comparison
			-- Test {INTEGER_NUMBER}.three_way_comparison.
		note
			testing: "covers/{INTEGER_NUMBER}.three_way_comparison"
		local
			i: like integer_number_to_be_tested
			j: INTEGER_NUMBER
		do
			i := integer_number_to_be_tested
			j := i + one
			if j ≤ i then -- An overflow may cause this comparison to succeed
				i := i - one
				j := i + one
			end
			assert ("negative", i ⋚ j ≍ - One)

			assert ("same_entity", i ⋚ i ≍ Zero)
			j := integer_number_from_native (i.value)
			assert ("same_integer_number", i ⋚ j ≍ Zero)

			j := i - one
			if j ≥ i then -- An overflow may cause this comparison to succeed
				i := i + one
				j := i - one
			end
			assert ("positive", i ⋚ j ≍ One)

			i := integer_number_to_be_tested
			j := integer_number_from_native (-17)
			assert ("three_way_comparison", attached (i ⋚ j))
		end

	test_min
			-- Test {INTEGER_NUMBER}.min.
		note
			testing: "covers/{INTEGER_NUMBER}.min"
		local
			i: like integer_number_to_be_tested
			j: INTEGER_NUMBER
		do
			i := integer_number_to_be_tested
			j := integer_number_from_native (i.value)
			assert ("i ≍ j", (i ∧ j) ≍ i)
			assert ("i ≍ j ok", min_ok (i, j, integer_number_from_native (3)))

			j := i + one
			if j ≤ i then -- An overflow may cause this comparison to succeed
				i := i - one
				j := i + one
			end
			assert ("i < j", (i ∧ j) ≍ i)
			assert ("i < j ok", min_ok (i, j, integer_number_from_native (3)))

			j := i - one
			if j ≥ i then -- An overflow may cause this comparison to succeed
				i := i + one
				j := i - one
			end
			assert ("i > j", (i ∧ j) ≍ j)
			assert ("i > j) ok", min_ok (i, j, integer_number_from_native (3)))
		end

	test_max
			-- Test {INTEGER_NUMBER}.max.
		note
			testing: "covers/{INTEGER_NUMBER}.max"
		local
			i: like integer_number_to_be_tested
			j: INTEGER_NUMBER
		do
			i := integer_number_to_be_tested
			j := integer_number_from_native (i.value)
			assert ("i ≍ j", (i ∨ j) ≍ i)
			assert ("i ≍ j ok", max_ok (i, j, integer_number_from_native (3)))

			j := i - one
			if j.value ≥ i.value then -- An overflow may cause this comparison to succeed
				i := i + one
				j := i - one
			end
			assert ("i > j", (i ∨ j) ≍ i)
			assert ("i > j ok", max_ok (i, j, integer_number_from_native (3)))

			j := i + one
			if j.value ≤ i.value then -- An overflow may cause this comparison to succeed
				i := i - one
				j := i + one
			end
			assert ("i < j", (i ∨ j) ≍ j)
			assert ("i < j) ok", max_ok (i, j, integer_number_from_native (3)))
		end

feature -- Test routines (Relationship)

	test_multipliable
			-- <Precursor>
			-- Test {INTEGER_NUMBER}.multipliable.
		note
			testing: "covers/{RATIONAL_NUMBER}.multipliable"
			testing: "covers/{INTEGER_NUMBER}.multipliable"
		local
			i: like integer_number_to_be_tested
			pq: RATIONAL_NUMBER
		do
			i := integer_number_from_native (7) -- Hope our implementation does not overflow here.
			pq := rational_number_from_pair (5, 3)
			check
				good_divisor: one.integer_divisible (gcd (pq.p, one)) -- One /= 0
				good_divisor2: pq.q.divisible (gcd (i, pq.q)) -- pq2.q /= 0
			end
			assert (
				"when does not overflow", not i.integer_product_overflows (one.integer_quotient (gcd (pq.p, one)), pq.q // gcd (i, pq.q)) ⇒ i.multipliable (pq)
				)
			assert ("when does not overflow ok", multipliable_ok (i, pq))

			if i.min_value_exists then
				i := i.min_value -- Our implementation must overflow here.
			end
			pq := rational_number_from_pair (5, 2)
			check
				good_divisor: one.integer_divisible (gcd (pq.p, one)) -- One /= 0
				good_divisor2: pq.q.divisible (gcd (i, pq.q)) -- pq2.q /= 0
			end
			assert (
				"when is not multipliable", not i.multipliable (pq) ⇒ i.integer_product_overflows (one.integer_quotient (gcd (pq.p, one)), pq.q // gcd (i, pq.q))
				)
			assert ("when is not multipliable ok", multipliable_ok (i, pq))
		end

	test_divisible
			-- Test {INTEGER_NUMBER}.divisible.
		note
			testing: "covers/{INTEGER_NUMBER}.divisible"
		local
			i: like integer_number_to_be_tested
			j: INTEGER_NUMBER
		do
			i := integer_number_to_be_tested
			j := integer_number_from_native (5)
			assert ("i.divisible (j)", i.divisible (j))

			j := j.zero
			assert ("not i.divisible (j)", not i.divisible (j))
		end

	test_divides
			-- Test {INTEGER_NUMBER}.divides.
		note
			testing: "covers/{INTEGER_NUMBER}.divides"
		local
			i: like integer_number_to_be_tested
			j: INTEGER_NUMBER
		do
			j := integer_number_from_native (6)
			i := integer_number_from_native (3)
			assert ("i | j", i | j)
			assert ("i | j ok", divides_ok (i, j, integer_number_from_native (2)))

			j := j + one
			assert ("not (i | j)", not (i | j))
			assert ("not (i | j) ok", divides_ok (i, j, integer_number_from_native (2)))
		end

feature -- Test routines (Operation)

	test_rational_product
			-- <Precursor>
			-- Test {INTEGER_NUMBER}.rational_product.
		note
			testing: "covers/{RATIONAL_NUMBER}.product"
			testing: "covers/{INTEGER_NUMBER}.rational_product"
		local
			i: like integer_number_to_be_tested
			pq: RATIONAL_NUMBER
		do
			i := integer_number_from_native (7) -- Hope our implementation does not overflow here.
			pq := rational_number_from_pair (5, 3)
			assert ("product", i.multipliable (i) ⇒ i.rational_product ( pq) ≍ rational_number_from_pair (35, 3))
			assert ("product_ok", rational_product_ok (i, pq))
		end

	test_rational_divisible
			-- <Precursor>
			-- Test {INTEGER_NUMBER}.rational_divisible.
		note
			testing: "covers/{RATIONAL_NUMBER}.divisible"
			testing: "covers/{INTEGER_NUMBER}.rational_divisible"
		local
			i: like integer_number_to_be_tested
			pq: RATIONAL_NUMBER
		do
			i := integer_number_from_native (7) -- Hope our implementation does not overflow here.
			pq := rational_number_from_pair (3, 5)
			check
				good_divisor: one.integer_divisible (gcd (pq.q, one))
				good_divisor2: pq ≭ zero ⇒ pq.p.divisible (gcd (i, pq.p))
			end
			assert (
				"when does not overflow",
				pq ≭ zero and then not i.integer_product_overflows (one.integer_quotient (gcd (pq.q, one)), pq.p // gcd (i, pq.p)) ⇒ i.rational_divisible (pq)
				)
			if i.min_value_exists then
				i := i.min_value -- Our implementation must overflow here.
			end
			pq := rational_number_from_pair (5, 2)
			assert (
				"when is not divisible",
				not i.rational_divisible (pq) ⇒ pq ≍ zero or else i.integer_product_overflows (one.integer_quotient (gcd (pq.q, one)), pq.p // gcd (i, pq.p)))
		end

	test_rational_quotient
			-- <Precursor>
			-- Test {INTEGER_NUMBER}.rational_quotient.
		note
			testing: "covers/{RATIONAL_NUMBER}.quotient"
			testing: "covers/{INTEGER_NUMBER}.rational_quotient"
		local
			i: like integer_number_to_be_tested
			pq: RATIONAL_NUMBER
		do
			i := integer_number_from_native (7) -- Hope our implementation does not overflow here.
			pq := rational_number_from_pair (3, 5)
			check
				good_divisor: i.rational_divisible (pq) -- pq.is_invertible and then i.multipliable (pq.inverse)) -- Please see `test_rational_divisible'.
			end
			assert ("quotient", i.rational_quotient (pq) ≍ rational_number_from_pair (3, 35))
			assert ("quotient_ok", quotient_ok (i))
		end

	test_modulus
			-- Test {INTEGER_NUMBER}.modulus.
		note
			testing: "covers/{INTEGER_NUMBER}.modulus"
		local
			i: like integer_number_to_be_tested
		do
			i := integer_number_to_be_tested
			assert ("modulus", attached i.modulus)
			assert ("modulus_ok", modulus_ok (i))
		end

	test_abs
			-- Test {INTEGER_NUMBER}.abs.
		note
			testing: "covers/{INTEGER_NUMBER}.abs"
		local
			i: like integer_number_to_be_tested
		do
			i := integer_number_to_be_tested
			assert ("abs", attached i.abs)
			assert ("abs_ok", abs_ok (i))
		end

	test_plus
			-- Test {INTEGER_NUMBER}.plus.
		note
			testing: "covers/{INTEGER_NUMBER}.plus"
		local
			i: like integer_number_to_be_tested
			j: INTEGER_NUMBER
		do
			i := integer_number_to_be_tested
			j := integer_number_from_native (1)
			assert ("plus", attached (i + j))
			assert ("plus_ok", plus_ok (i, j, integer_number_from_native (3)))
		end

	test_identity
			-- Test {INTEGER_NUMBER}.identity.
		note
			testing: "covers/{INTEGER_NUMBER}.identity"
		local
			i: like integer_number_to_be_tested
		do
			i := integer_number_to_be_tested
			assert ("identity", attached (+ i))
			assert ("identity_ok", identity_ok (i))
		end

	test_minus
			-- Test {INTEGER_NUMBER}.minus.
		note
			testing: "covers/{INTEGER_NUMBER}.minus"
		local
			i: like integer_number_to_be_tested
			j: INTEGER_NUMBER
		do
			i := integer_number_to_be_tested
			j := i - one
			if j.value > i.value then -- An overflow may cause this comparison to succeed
				i := i + one
				j := i - one
			end
			check
				small_enough: j ≤ i -- j = i - 1
			end
			assert ("minus", attached (i - j))
			assert ("minus ok", minus_ok (i, j, integer_number_from_native (3)))
		end

	test_opposite
			-- Test {INTEGER_NUMBER}.opposite.
		note
			testing: "covers/{INTEGER_NUMBER}.opposite"
		local
			i: like integer_number_to_be_tested
		do
			i := integer_number_to_be_tested
			assert ("opposite", attached (- i))
			assert ("opposite_ok", opposite_ok (i))
		end

	test_product
			-- Test {INTEGER_NUMBER}.product.
		note
			testing: "covers/{INTEGER_NUMBER}.product"
		local
			i: like integer_number_to_be_tested
			j: INTEGER_NUMBER
		do
			i := integer_number_to_be_tested
			j := integer_number_from_native (2)
			assert ("product", attached (i ⋅ j))
			assert ("product ok", product_ok (i, j, integer_number_from_native (2)))
		end

	test_quotient
			-- Test {INTEGER_NUMBER}.quotient.
		note
			testing: "covers/{INTEGER_NUMBER}.quotient"
		local
			i: like integer_number_to_be_tested
			j: INTEGER_NUMBER
		do
			i := integer_number_from_native (7) -- Hope our implementation does not overflow here.
			j := integer_number_from_native (94)
			check
				good_divisor: i.divisible (j) -- j /= 0
			end
			assert ("quotient", (i / j) ≍ rational_number_from_pair (7, 94))
			assert ("quotient_ok", quotient_ok (i))
		end

	test_integer_quotient
			-- Test {INTEGER_NUMBER}.integer_quotient.
		note
			testing: "covers/{INTEGER_NUMBER}.integer_quotient"
		local
			i: like integer_number_to_be_tested
			j: INTEGER_NUMBER
		do
			i := integer_number_to_be_tested
			j := integer_number_from_native (2)
			check
				i.divisible (j) -- j /= 0
			end
			assert ("integer_quotient", attached (i // j))
			assert ("integer_quotient ok", integer_quotient_ok (i, j))
		end

	test_integer_remainder
			-- Test {INTEGER_NUMBER}.integer_remainder.
		note
			testing: "covers/{INTEGER_NUMBER}.integer_remainder"
		local
			i: like integer_number_to_be_tested
			j: INTEGER_NUMBER
		do
			i := integer_number_to_be_tested
			j := integer_number_from_native (2)
			check
				i.divisible (j) -- j /= 0
			end
			assert ("integer_remainder", attached (i \\ j))
			assert ("integer_remainder ok", integer_remainder_ok (i, j))
		end

feature -- Test routines (Conversion)

	test_to_natural_number
			-- Test {INTEGER_NUMBER}.to_natural_number.
		note
			testing: "covers/{INTEGER_NUMBER}.to_natural_number"
		local
			i: like integer_number_to_be_tested
		do
			i := integer_number_from_native (43)
			assert ("i.is_natural", i.is_natural)
			assert ("i.to_natural_number", attached i.to_natural_number)

			i := integer_number_to_be_tested
			assert ("to_natural_number", i.is_natural ⇒ attached i.to_natural_number)
		end

feature -- Properties (Membership)

	is_not_in_ok (i: INTEGER_NUMBER; s: SET [INTEGER_NUMBER]): BOOLEAN
			-- Do the properties verified within number theory hold for {INTEGER_NUMBER}.is_not_in?
		do
			check
				another_definition: i ∉ s = s ∌ i
			then
				Result := True
			end
		end

feature -- Properties (Comparison)

	equals_ok (i, j, k: INTEGER_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {INTEGER_NUMBER}.equals?
		do
			check
				reflexive: i ≍ i
				symmetric: i ≍ j ⇒ j ≍ i
				transitive: i ≍ j and j ≍ k ⇒ i ≍ k
				euclidian: i ≍ j and i ≍ k ⇒ j ≍ k
			then
				Result := True
			end
		end

	unequals_ok (i, j: INTEGER_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {INTEGER_NUMBER}.unequals?
		do
			check
				alternate_definition: i ≭ j = (i.value /= j.value)
				irreflexive: not (i ≭ i)
			then
				Result := True
			end
		end

	is_less_ok (i, j, k: INTEGER_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {INTEGER_NUMBER}.is_less?
		do
			check
				irreflexive: not (i < i)
				asymmetric: i < j ⇒ not (j < i)
				transitive: i < j and j < k ⇒ i < k
			then
				Result := True
			end
		end

	is_less_equal_ok (i, j, k: INTEGER_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {INTEGER_NUMBER}.is_less_equal?
		do
			check
				alternate_definition: i ≤ j = (i.value ≤ j.value)
				reflexive: i ≤ i
				transitive: i ≤ j and j ≤ k ⇒ i ≤ k
				antisymmetric: i ≤ j and j ≤ i ⇒ i ≍ j
			then
				Result := True
			end
		end

	is_greater_ok (i, j, k: INTEGER_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {INTEGER_NUMBER}.is_greater?
		do
			check
				alternate_definition: i > j = (i.value > j.value)
				yet_another_definition: i > j = not (i ≤ j)
				irreflexive: not (i > i)
				asymmetric: i > j ⇒ not (j > i)
				transitive: i > j and j > k ⇒ i > k
			then
				Result := True
			end
		end

	is_greater_equal_ok (i, j, k: INTEGER_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {INTEGER_NUMBER}.is_greater_equal?
		do
			check
				alternate_definition: i ≥ j = (i.value ≥ j.value)
				yet_another_definition: i ≥ j = not (i < j)
				reflexive: i ≥ i
				transitive: i ≥ j and j ≥ k ⇒ i ≥ k
				antisymmetric: i ≥ j and j ≥ i ⇒ i ≍ j
			then
				Result := True
			end
		end

	min_ok (i, j, k: INTEGER_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {INTEGER_NUMBER}.min?
		do
			check
				idempotent: (i ∧ i) ≍ i
				commutative: (i ∧ j) ≍ (j ∧ i)
				associative: ((i ∧ j) ∧ k) ≍ (i ∧ (j ∧ k))
			then
				Result := True
			end
		end

	max_ok (i, j, k: INTEGER_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {INTEGER_NUMBER}.max?
		do
			check
				idempotent: (i ∨ i) ≍ i
				commutative: (i ∨ j) ≍ (j ∨ i)
				associative: ((i ∨ j) ∨ k) ≍ (i ∨ (j ∨ k))
			then
				Result := True
			end
		end

feature -- Properties (Relationship)

	divides_ok (i, j, k: INTEGER_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {INTEGER_NUMBER}.divides?
		do
			check
				quasi_reflexive: i ≭ zero ⇒ i | i
				transitive: i | j and j | k ⇒ i | k
				antisymmetric: i | j and j | i ⇒ i ≍ j
			then
				Result := True
			end
		end

feature -- Properties (Operation)

	modulus_ok (i: INTEGER_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {INTEGER_NUMBER}.modulus?
		do
			check
				when_negative: i < zero ⇒ i.modulus ≍ - i
				when_non_negative: i ≥ zero ⇒ i.modulus ≍ i
			then
				Result := True
			end
		end

	abs_ok (i: INTEGER_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {INTEGER_NUMBER}.abs?
		do
			check
				when_negative: i < zero ⇒ i.abs ≍ - i
				when_non_negative: i ≥ zero ⇒ i.abs ≍ i
			then
				Result := True
			end
		end

	plus_ok (i, j, k: INTEGER_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {INTEGER_NUMBER}.plus?
		do
			check
				neutral_left_term: zero.integer_plus (i) ≍ i
				neutral_right_term: (i + zero) ≍ i
				commutative: (i + j) ≍ (j + i)
				associative: ((i + j) + k) ≍ (i + (j + k))
			then
				Result := True
			end
		end

	identity_ok (i: INTEGER_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {INTEGER_NUMBER}.identity?
		do
			check
				stable: + + i ≍ i
				as_left_term: + i ≍ (i + zero)
				as_right_term: + i ≍ zero.integer_plus (i)
			then
				Result := True
			end
		end

	minus_ok (i, j, k: INTEGER_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {INTEGER_NUMBER}.minus?
		do
			check
				neutral_subtrahend: (i - zero) ≍ i
				oppositely_homomorphic: j ≤ i and k ≤ i ⇒ (k ≤ j ⇒ (i - k) ≥ (i - j))
				oppositely_isomorphic: j ≤ i and k ≤ i ⇒ (k < j ⇒ i - k > i - j)
			then
				Result := True
			end
		end

	opposite_ok (i: INTEGER_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {INTEGER_NUMBER}.opposite?
		do
			check
				opposite_left_term: ((- i) + i) ≍ zero
				opposite_right_term: (i + (- i)) ≍ zero
				as_subtrahend: - i ≍ zero.integer_minus (i)
				as_left_factor: - i ≍ (i ⋅ (- one))
				as_right_factor: - i ≍ ((- one) ⋅ i)
				divisible: i.divisible (- one) -- (- one).is_invertible
				as_quotient: - i ≍ (i // (- one))
			then
				Result := True
			end
		end

	product_ok (i, j, k: INTEGER_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {INTEGER_NUMBER}.product?
		do
			check
				neutral_left_factor: one.integer_product (i) ≍ i
				neutral_right_factor: i ⋅ one ≍ i
				absorbing_left_factor: zero.integer_product (i) ≍ zero
				absorbing_right_factor: i ⋅ zero ≍ zero
				commutative: (i ⋅ j) ≍ (j ⋅ i)
				associative: ((i ⋅ j) ⋅ k) ≍ (i ⋅ (j ⋅ k))
			then
				Result := True
			end
		end

	integer_quotient_ok (i, j: INTEGER_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {INTEGER_NUMBER}.integer_quotient?
		do
			check
				absorbing_dividend: zero.integer_divisible (i) ⇒ (zero.integer_quotient (i)) ≍ zero
				good_divisor: i.divisible (one) -- one /= 0
				neutral_divisor: (i // one) ≍ i
				related_to_remainder: i.divisible (j) ⇒ i ≍ ((j ⋅ (i // j)) + (i \\ j))
			then
				Result := True
			end
		end

	integer_remainder_ok (i, j: INTEGER_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {INTEGER_NUMBER}.integer_remainder?
		do
			check
				absorbing_dividend: i ≍ zero and i.divisible (j) ⇒ (i \\ j) ≍ zero
				upper_bounded: i.divisible (j) ⇒ (i \\ j) < j
				related_to_quotient: i.divisible (j) ⇒ i ≍ ((j ⋅ (i // j)) + (i \\ j))
			then
				Result := True
			end
		end

feature {NONE} -- Factory (element to be tested)

	integer_number_to_be_tested: INTEGER_NUMBER
			-- Integer number meant to be under tests
		deferred
		end

feature -- Anchor

	native_integer_anchor: INTEGER
			-- Anchor for the native representation of the value of an integer number
			--| TODO: Make it target dependant.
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
