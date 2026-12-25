note
	description: "Test suite for {NATURAL_NUMBER}"
	author: "Rosivaldo F Alves"
	date: "$Date$"
	revision: "$Revision$"
	testing: "type/manual"

deferred class
	NATURAL_NUMBER_TESTS

inherit
	INTEGER_NUMBER_TESTS
		rename
			test_value as test_integer_value,
			test_is_in as test_integer_is_in,
			test_is_not_in as test_integer_is_not_in,
			test_zero as test_integer_zero,
			test_one as test_integer_one,
			test_equals as test_integer_equals,
			test_unequals as test_integer_unequals,
			test_is_less as test_integer_is_less,
			test_is_less_equal as test_integer_is_less_equal,
			test_is_greater as test_integer_is_greater,
			test_is_greater_equal as test_integer_is_greater_equal,
			test_three_way_comparison as test_integer_three_way_comparison,
			test_min as test_integer_min,
			test_max as test_integer_max,
			test_divisible as test_integer_divisible,
			test_divides as test_integer_divides,
			test_plus as test_integer_plus,
			test_identity as test_integer_identity,
			test_minus as test_integer_minus,
			test_product as test_integer_product,
			is_not_in_ok as integer_is_not_in_ok,
			equals_ok as integer_equals_ok,
			unequals_ok as integer_unequals_ok,
			is_less_ok as integer_is_less_ok,
			is_less_equal_ok as integer_is_less_equal_ok,
			is_greater_ok as integer_is_greater_ok,
			is_greater_equal_ok as integer_is_greater_equal_ok,
			min_ok as integer_min_ok,
			max_ok as integer_max_ok,
			divides_ok as integer_divides_ok,
			plus_ok as integer_plus_ok,
			identity_ok as integer_identity_ok,
			minus_ok as integer_minus_ok,
			product_ok as integer_product_ok,
			test_to_natural_number as test_identity,
			integer_number_to_be_tested as natural_number_to_be_tested
		redefine
			test_all,
			test_sign,
			test_is_invertible,
			test_is_natural,
			test_rational_is_less,
			test_rational_is_less_equal,
			test_rational_is_greater,
			test_rational_is_greater_equal,
			test_rational_three_way_comparison,
			test_rational_min,
			test_rational_max,
			test_integer_is_less,
			test_integer_is_less_equal,
			test_integer_is_greater,
			test_integer_is_greater_equal,
			test_integer_three_way_comparison,
			test_integer_min,
			test_integer_max,
			test_rational_divisible,
			test_multipliable,
			test_integer_divides,
			test_quotient,
			test_rational_product,
			test_rational_quotient,
			test_integer_minus,
			test_identity
		end

feature -- Access

	zero: like natural_number_to_be_tested
			-- The natural number 0
		deferred
		ensure then
			zero: Result.value = 0
		end

	one: like natural_number_to_be_tested
			-- The natural number 1
		deferred
		ensure then
			one: Result.value = 1
		end

	two: like natural_number_to_be_tested
			-- The natural number 2
		deferred
		ensure then
			one: Result.value = 2
		end

feature -- Test routines (All)

	test_all
			-- Test every routine of {NATURAL_NUMBER}.
		note
			testing: "covers/{NATURAL_NUMBER}"
		do
			Precursor {INTEGER_NUMBER_TESTS}
			test_value
			test_is_in
			test_is_not_in
			test_zero
			test_one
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
			test_plus
			test_identity
			test_minus
			test_product
			test_natural_quotient
			test_natural_remainder
		end

feature -- Test routines (Primitive)

	test_value
			-- Test {NATURAL_NUMBER}.value.
		note
			testing: "covers/{NATURAL_NUMBER}.value"
		do
			assert ("value", attached natural_number_to_be_tested.value)
		end

feature -- Test routines (Membership)

	test_is_in
			-- Test {NATURAL_NUMBER}.is_in.
		note
			testing: "covers/{NATURAL_NUMBER}.is_in"
		local
			n: like natural_number_to_be_tested
			s: SET [NATURAL_NUMBER]
		do
			n := natural_number_to_be_tested
			create {EFFECTIVE_SET [NATURAL_NUMBER]} s
			s := s.extended (n, create {REFERENCE_EQUALITY [NATURAL_NUMBER]})
			assert ("n ∈ s", n ∈ s)

			s := s / n
			assert ("not (n ∈ s)", not (n ∈ s))
		end

	test_is_not_in
			-- Test {NATURAL_NUMBER}.is_not_in.
		note
			testing: "covers/{NATURAL_NUMBER}.is_not_in"
		local
			n: like natural_number_to_be_tested
			s: SET [NATURAL_NUMBER]
		do
			n := natural_number_to_be_tested
			create {EFFECTIVE_SET [NATURAL_NUMBER]} s
			assert ("n ∉ s", n ∉ s)
			assert ("n ∉ s ok", is_not_in_ok (n, s))

			s := s.extended (n, create {REFERENCE_EQUALITY [NATURAL_NUMBER]})
			assert ("not (n ∉ s)", not (n ∉ s))
			assert ("not (n ∉ s) ok", is_not_in_ok (n, s))
		end

feature -- Test routines (Access)

	test_sign
			-- <Precursor>
			-- Test {NATURAL_NUMBER}.sign.
		note
			testing: "covers/{INTEGER_NUMBER}.sign"
			testing: "covers/{NATURAL_NUMBER}.sign"
		local
			n: like natural_number_to_be_tested
		do
			n := zero
			assert ("unchanged zero", (- n).sign ≍ zero)
			assert ("just zero", n.sign ≍ zero)
			assert ("just zero ok", sign_ok (n))

			n := natural_number_from_native (23)
			assert ("positive", n.sign ≍ one)
			assert ("sign", attached natural_number_to_be_tested.sign)
			assert ("sign ok", sign_ok (n))
		end

	test_zero
			-- Test {NATURAL_NUMBER}.zero.
		note
			testing: "covers/{NATURAL_NUMBER}.zero"
		do
			assert ("zero", attached natural_number_to_be_tested.Zero)
		end

	test_one
			-- Test {NATURAL_NUMBER}.one.
		note
			testing: "covers/{NATURAL_NUMBER}.one"
		do
			assert ("one", attached natural_number_to_be_tested.One)
		end

feature -- Test routines (Quality)

	test_is_invertible
			-- <Precursor>
			-- Test {NATURAL_NUMBER}.is_invertible.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_invertible"
			testing: "covers/{INTEGER_NUMBER}.is_invertible"
			testing: "covers/{NATURAL_NUMBER}.is_invertible"
		local
			n: like natural_number_to_be_tested
		do
			n := natural_number_from_native (4)
			assert ("n.is_invertible", n.is_invertible)

			n := natural_number_from_native (0)
			assert ("not n.is_invertible", not n.is_invertible)

			n := natural_number_to_be_tested
			assert ("is_invertible", n.is_invertible ⇒ True)
		end

	test_is_natural
			-- Test {NATURAL_NUMBER}.is_natural.
		note
			testing: "covers/{NATURAL_NUMBER}.is_natural"
--		local
--			n: like natural_number_to_be_tested
		do
				-- TODO: Fix it.
----			n := integer_number_from_native (-30)
--			assert ("not n.is_natural", not n.is_natural)

----			n := integer_number_from_native (43)
--			assert ("n.is_natural", n.is_natural)
--
--			n := natural_number_to_be_tested
--			assert ("is_natural", n.is_natural ⇒ True)
		end

feature -- Test routines (Comparison)

	test_rational_is_less
			-- <Precursor>
			-- Test {NATURAL_NUMBER}.rational_is_less.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_less"
			testing: "covers/{INTEGER_NUMBER}.rational_is_less"
			testing: "covers/{NATURAL_NUMBER}.rational_is_less"
		local
			n: like natural_number_to_be_tested
			pq: RATIONAL_NUMBER
		do
			n := natural_number_from_native (2)
			pq := rational_number_from_pair (24, 8)
			assert ("n < pq", n.rational_is_less (pq))
			assert ("n < pq ok", rational_is_less_ok (n, pq, rational_number_from_pair (63, -14)))

			n := natural_number_from_native (4)
			pq := rational_number_from_pair (24, 6)
			assert ("same_rational", not n.rational_is_less (pq))
			assert ("same_rational ok", rational_is_less_ok (n, pq, rational_number_from_pair (36, -41)))

			n := natural_number_from_native (5)
			pq := rational_number_from_pair (32, 94)
			assert ("n > pq", not n.rational_is_less (pq))
			assert ("n > pq ok", rational_is_less_ok (n, pq, rational_number_from_pair (54, 15)))

			n := natural_number_to_be_tested
			pq := rational_number_from_pair (15, -57)
			assert ("is_less", n.rational_is_less (pq) ⇒ True)
			assert ("is_less ok", rational_is_less_ok (n, pq, rational_number_from_pair (-15, 90)))
		end

	test_rational_is_less_equal
			-- <Precursor>
			-- Test {NATURAL_NUMBER}.rational_is_less_equal.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_less_equal"
			testing: "covers/{INTEGER_NUMBER}.rational_is_less_equal"
			testing: "covers/{NATURAL_NUMBER}.rational_is_less_equal"
		local
			n: like natural_number_to_be_tested
			pq: RATIONAL_NUMBER
		do
			n := natural_number_from_native (1)
			pq := rational_number_from_pair (24, 14)
			assert ("n ≤ pq", n.rational_is_less_equal (pq))
			assert ("n ≤ pq ok", rational_is_less_equal_ok (n, pq, rational_number_from_pair (63, -14)))

			n := natural_number_from_native (3)
			pq := rational_number_from_pair (24, 8)
			assert ("same_rational", n.rational_is_less_equal (pq))
			assert ("same_rational ok", rational_is_less_equal_ok (n, pq, rational_number_from_pair (36, -41)))

			n := natural_number_from_native (3)
			pq := rational_number_from_pair (32, 94)
			assert ("n > pq", not n.rational_is_less_equal (pq))
			assert ("n > pq ok", rational_is_less_equal_ok (n, pq, rational_number_from_pair (54, 15)))

			n := natural_number_to_be_tested
			pq := rational_number_from_pair (15, -57)
			assert ("is_less_equal", n.rational_is_less_equal (pq) ⇒ True)
			assert ("is_less_equal ok", rational_is_less_equal_ok (n, pq, rational_number_from_pair (-15, 90)))
		end

	test_rational_is_greater
			-- <Precursor>
			-- Test {NATURAL_NUMBER}.rational_is_greater.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_greater"
			testing: "covers/{INTEGER_NUMBER}.rational_is_greater"
			testing: "covers/{NATURAL_NUMBER}.rational_is_greater"
		local
			n: like natural_number_to_be_tested
			pq: RATIONAL_NUMBER
		do
			n := natural_number_from_native (5)
			pq := rational_number_from_pair (24, 6)
			assert ("n > pq", n.rational_is_greater (pq))
			assert ("n > pq ok", rational_is_greater_ok (n, pq, rational_number_from_pair (63, -14)))

			n := natural_number_from_native (4)
			pq := rational_number_from_pair (24, 6)
			assert ("same_rational", not n.rational_is_greater (pq))
			assert ("same_rational ok", rational_is_greater_ok (n, pq, rational_number_from_pair (36, -41)))

			n := natural_number_from_native (2)
			pq := rational_number_from_pair (34, 2)
			assert ("n < pq", not n.rational_is_greater (pq))
			assert ("n < pq ok", rational_is_greater_ok (n, pq, rational_number_from_pair (54, 15)))

			n := natural_number_to_be_tested
			pq := rational_number_from_pair (15, -57)
			assert ("is_greater", n.rational_is_greater (pq) ⇒ True)
			assert ("is_greater ok", rational_is_greater_ok (n, pq, rational_number_from_pair (-15, 90)))
		end

	test_rational_is_greater_equal
			-- <Precursor>
			-- Test {NATURAL_NUMBER}.rational_is_greater_equal.
		note
			testing: "covers/{RATIONAL_NUMBER}.is_greater_equal"
			testing: "covers/{INTEGER_NUMBER}.rational_is_greater_equal"
			testing: "covers/{NATURAL_NUMBER}.rational_is_greater_equal"
		local
			i: like natural_number_to_be_tested
			pq: RATIONAL_NUMBER
		do
			i := natural_number_from_native (5)
			pq := rational_number_from_pair (24, 6)
			assert ("i ≥ pq", i.rational_is_greater_equal (pq))
			assert ("i ≥ pq ok", rational_is_greater_equal_ok (i, pq, rational_number_from_pair (63, -14)))

			i := natural_number_from_native (4)
			pq := rational_number_from_pair (24, 6)
			assert ("same_rational", i.rational_is_greater_equal (pq))
			assert ("same_rational ok", rational_is_greater_equal_ok (i, pq, rational_number_from_pair (36, -41)))

			i := natural_number_from_native (1)
			pq := rational_number_from_pair (34, 2)
			assert ("i < pq", not i.rational_is_greater_equal (pq))
			assert ("i < pq ok", rational_is_greater_equal_ok (i, pq, rational_number_from_pair (54, 15)))

			i := natural_number_to_be_tested
			pq := rational_number_from_pair (15, -57)
			assert ("is_greater_equal", i.rational_is_greater_equal (pq) ⇒ True)
			assert ("is_greater_equal ok", rational_is_greater_equal_ok (i, pq, rational_number_from_pair (-15, 90)))
		end

	test_rational_three_way_comparison
			-- <Precursor>
			-- Test {NATURAL_NUMBER}.rational_three_way_comparison.
		note
			testing: "covers/{RATIONAL_NUMBER}.three_way_comparison"
			testing: "covers/{INTEGER_NUMBER}.rational_three_way_comparison"
			testing: "covers/{NATURAL_NUMBER}.rational_three_way_comparison"
		local
			n: like natural_number_to_be_tested
			pq: RATIONAL_NUMBER
		do
			n := natural_number_from_native (2)
			pq := rational_number_from_pair (24, 6)
			assert ("n < pq", n.rational_three_way_comparison (pq) ≍ - one)

			n := natural_number_from_native (2)
			pq := rational_number_from_pair (24, 12)
			assert ("same_rational", n.rational_three_way_comparison (pq) ≍ zero)

			n := natural_number_from_native (1)
			pq := rational_number_from_pair (32, 94)
			assert ("n > pq", n.rational_three_way_comparison (pq) ≍ one)

			n := natural_number_to_be_tested
			pq := rational_number_from_pair (15, -57)
			assert ("three_way_comparison", attached n.rational_three_way_comparison (pq))
		end

	test_rational_min
			-- <Precursor>
			-- Test {NATURAL_NUMBER}.rational_min.
		note
			testing: "covers/{RATIONAL_NUMBER}.min"
			testing: "covers/{INTEGER_NUMBER}.rational_min"
			testing: "covers/{NATURAL_NUMBER}.rational_min"
		local
			n: like natural_number_to_be_tested
			pq: RATIONAL_NUMBER
		do
			n := natural_number_from_native (2)
			pq := rational_number_from_pair (24, 6)
			assert ("n < pq", n.rational_min (pq) ≍ n)
			assert ("n < pq ok", rational_min_ok (n, pq, rational_number_from_pair (63, -14)))

			n := natural_number_from_native (2)
			pq := rational_number_from_pair (24, 12)
			assert ("same_rational", n.rational_min (pq) ≍ n)
			assert ("same_rational ok", rational_min_ok (n, pq, rational_number_from_pair (36, -41)))

			n := natural_number_from_native (1)
			pq := rational_number_from_pair (32, 94)
			assert ("n > pq", n.rational_min (pq) ≍ pq)
			assert ("n > pq ok", rational_min_ok (n, pq, rational_number_from_pair (54, 15)))

			n := natural_number_to_be_tested
			pq := rational_number_from_pair (15, -57)
			assert ("min", attached n.rational_min (pq))
			assert ("min ok", rational_min_ok (n, pq, rational_number_from_pair (-15, 90)))
		end

	test_rational_max
			-- <Precursor>
			-- Test {NATURAL_NUMBER}.rational_max.
		note
			testing: "covers/{RATIONAL_NUMBER}.max"
			testing: "covers/{INTEGER_NUMBER}.rational_max"
			testing: "covers/{NATURAL_NUMBER}.rational_max"
		local
			n: like natural_number_to_be_tested
			pq: RATIONAL_NUMBER
		do
			n := natural_number_from_native (2)
			pq := rational_number_from_pair (24, 6)
			assert ("n < pq", n.rational_max (pq) ≍ pq)
			assert ("n < pq ok", rational_max_ok (n, pq, rational_number_from_pair (63, -14)))

			n := natural_number_from_native (2)
			pq := rational_number_from_pair (24, 12)
			assert ("same_rational", n.rational_max (pq) ≍ n)
			assert ("same_rational ok", rational_max_ok (n, pq, rational_number_from_pair (36, -41)))

			n := natural_number_from_native (1)
			pq := rational_number_from_pair (32, 94)
			assert ("n > pq", n.rational_max (pq) ≍ n)
			assert ("n > pq ok", rational_max_ok (n, pq, rational_number_from_pair (54, 15)))

			n := natural_number_to_be_tested
			pq := rational_number_from_pair (15, -57)
			assert ("max", attached n.rational_max (pq))
			assert ("max ok", rational_max_ok (n, pq, rational_number_from_pair (-15, 90)))
		end

	test_integer_is_less
			-- <Precursor>
			-- Test {NATURAL_NUMBER}.integer_is_less.
		note
			testing: "covers/{INTEGER_NUMBER}.is_less"
			testing: "covers/{NATURAL_NUMBER}.integer_is_less"
		local
			n: like natural_number_to_be_tested
			i: INTEGER_NUMBER
		do
			n := natural_number_to_be_tested ∨ one
			if n ≍ zero then
				n := n + one
			end
			i := n + one
			if i ≤ n then -- Because of an overflow
				check
					small_enough: one ≤ n -- n = natural_number_to_be_tested ∨ one
				end
				n := n - one
				i := n + one
			end
			assert ("n < i", n.integer_is_less (i))
			assert ("n < i ok", integer_is_less_ok (n, i, integer_number_from_native (3)))

			i := integer_number_from_native (n.value.as_integer_32)
			assert ("not (n < i)", not n.integer_is_less (i))
			assert ("not (n < i) ok", integer_is_less_ok (n, i, integer_number_from_native (3)))

			check
				small_enough: one ≤ n -- n = natural_number_to_be_tested ∨ one
			end
			i := n - one
			assert ("again: not (n < i)", not n.integer_is_less (i))
			assert ("again: not (n < i) ok", integer_is_less_ok (n, i, integer_number_from_native (3)))
		end

	test_integer_is_less_equal
			-- <Precursor>
			-- Test {INTEGER_NUMBER}.integer_is_less_equal.
		note
			testing: "covers/{INTEGER_NUMBER}.is_less_equal"
			testing: "covers/{INTEGER_NUMBER}.integer_is_less_equal"
		local
			n: like natural_number_to_be_tested
			i: INTEGER_NUMBER
		do
			n := natural_number_to_be_tested
			i := integer_number_from_native (n.value.as_integer_32)
			assert ("equal: n ≤ i", n.integer_is_less_equal (i))
			assert ("equal: n ≤ i ok", integer_is_less_equal_ok (n, i, integer_number_from_native (3)))

			if n ≍ zero then
				n := n + one
			end
			i := n + one
			if i ≤ n then -- Because of an overflow
				n := n - one
				i := n + one
			end
			assert ("less: n ≤ i", n.integer_is_less_equal (i))
			assert ("less: n ≤ i ok", integer_is_less_equal_ok (n, i, integer_number_from_native (3)))
			i := n - one
			if i ≥ n then -- Because of an overflow
				n := n + one
				i := n - one
			end
			assert ("not (n ≤ i)", not n.integer_is_less_equal (i))
			assert ("not (n ≤ i) ok", integer_is_less_equal_ok (n, i, integer_number_from_native (3)))
		end

	test_integer_is_greater
			-- <Precursor>
			-- Test {NATURAL_NUMBER}.integer_is_greater.
		note
			testing: "covers/{INTEGER_NUMBER}.is_greater"
			testing: "covers/{NATURAL_NUMBER}.integer_is_greater"
		local
			n: like natural_number_to_be_tested
			i: INTEGER_NUMBER
		do
			n := natural_number_to_be_tested ∨ one
			check
				small_enough: one ≤ n -- n = natural_number_to_be_tested ∨ one
			end
			i := n - one
			assert ("n > i", n.integer_is_greater (i))
			assert ("n > i ok", integer_is_greater_ok (n, i, integer_number_from_native (3)))

			i := integer_number_from_native (n.value.as_integer_32)
			assert ("equal: not (n > i)", not n.integer_is_greater (i))
			assert ("equal: not (n > i) ok", integer_is_greater_ok (n, i, integer_number_from_native (3)))

			i := n + one
			if i ≤ n then -- Because of an overflow
				check
					small_enough: one ≤ n -- n = natural_number_to_be_tested ∨ one
				end
				n := n - one
				i := n + one
			end
			assert ("less: not (n > i)", not n.integer_is_greater (i))
			assert ("again: not (n > i) ok", integer_is_greater_ok (n, i, integer_number_from_native (3)))
		end

	test_integer_is_greater_equal
			-- <Precursor>
			-- Test {NATURAL_NUMBER}.integer_is_greater_equal.
		note
			testing: "covers/{INTEGER_NUMBER}.is_greater_equal"
			testing: "covers/{NATURAL_NUMBER}.integer_is_greater_equal"
		local
			n: like natural_number_to_be_tested
			i: INTEGER_NUMBER
		do
			n := natural_number_to_be_tested ∨ one
			i := integer_number_from_native (n.value.as_integer_32)
			assert ("equal: n ≥ i", n.integer_is_greater_equal (i))
			assert ("equal: n ≥ i ok", integer_is_greater_equal_ok (n, i, integer_number_from_native (3)))

			check
				small_enough: one ≤ n -- n = natural_number_to_be_tested ∨ one
			end
			i := n - one
			assert ("greater: n ≥ i", n.integer_is_greater_equal (i))
			assert ("greater: n ≥ i ok", integer_is_greater_equal_ok (n, i, integer_number_from_native (3)))

			i := n + one
			if i ≤ n then -- Because of an overflow
				check
					small_enough: one ≤ n -- n = natural_number_to_be_tested ∨ one
				end
				n := n - one
				i := n + one
			end
			assert ("not (n ≥ i)", not n.integer_is_greater_equal (i))
			assert ("not (n ≥ i) ok", integer_is_greater_equal_ok (n, i, integer_number_from_native (3)))
		end

	test_integer_three_way_comparison
			-- <Precursor>
			-- Test {NATURAL_NUMBER}.integer_three_way_comparison.
		note
			testing: "covers/{INTEGER_NUMBER}.three_way_comparison"
			testing: "covers/{NATURAL_NUMBER}.integer_three_way_comparison"
		local
			n: like natural_number_to_be_tested
			i: INTEGER_NUMBER
		do
			n := natural_number_to_be_tested ∨ one
			i := n + one
			if i ≤ n then -- An overflow may cause this comparison to succeed
				check
					small_enough: one ≤ n -- n = natural_number_to_be_tested ∨ one
				end
				n := n - one
				i := n + one
			end
			assert ("negative", n.integer_three_way_comparison (i) ≍ - One)

			assert ("same_entity", n.integer_three_way_comparison (n) ≍ Zero)
			i := integer_number_from_native (n.value.as_integer_32)
			assert ("same_natural_number", n.integer_three_way_comparison (i) ≍ Zero)

			check
				small_enough: one ≤ n -- n = natural_number_to_be_tested ∨ one
			end
			i := n - one
			assert ("positive", n.integer_three_way_comparison (i) ≍ One)

			n := natural_number_to_be_tested
			i := integer_number_from_native (-17)
			assert ("integer_three_way_comparison", attached n.integer_three_way_comparison (i))
		end

	test_three_way_comparison
			-- Test {NATURAL_NUMBER}.three_way_comparison.
		note
			testing: "covers/{NATURAL_NUMBER}.three_way_comparison"
		local
			n: like natural_number_to_be_tested
			m: NATURAL_NUMBER
		do
			n := natural_number_to_be_tested ∨ one
			m := n + one
			if m ≤ n then -- An overflow may cause this comparison to succeed
				check
					small_enough: one ≤ n -- n = natural_number_to_be_tested ∨ one
				end
				n := n - one
				m := n + one
			end
			assert ("negative", n ⋚ m ≍ - One)

			assert ("same_entity", n ⋚ n ≍ Zero)
			m := natural_number_from_native (n.value)
			assert ("same_natural_number", n ⋚ m ≍ Zero)

			check
				small_enough: one ≤ n -- n = natural_number_to_be_tested ∨ one
			end
			m := n - one
			assert ("positive", n ⋚ m ≍ One)

			n := natural_number_to_be_tested
			m := natural_number_from_native (17)
			assert ("three_way_comparison", attached (n ⋚ m))
		end

	test_integer_min
			-- <Precursor>
			-- Test {NATURAL_NUMBER}.integer_min.
		note
			testing: "covers/{INTEGER_NUMBER}.min"
			testing: "covers/{NATURAL_NUMBER}.integer_min"
		local
			n: like natural_number_to_be_tested
			i: INTEGER_NUMBER
		do
			n := natural_number_to_be_tested ∨ one
			i := integer_number_from_native (n.value.as_integer_32)
			assert ("n ≍ i", n.integer_min (i) ≍ n)
			assert ("n ≍ i ok", integer_min_ok (n, i, integer_number_from_native (3)))

			i := n + one
			if i ≤ n then -- Because of an overflow
				n := n - one
				i := n + one
			end
			assert ("n < i", n.integer_min (i) ≍ n)
			assert ("n < i ok", integer_min_ok (n, i, integer_number_from_native (3)))

			check
				small_enough: one ≤ n -- n = natural_number_to_be_tested ∨ one
			end
			i := n - one
			assert ("n > i", n.integer_min (i) ≍ i)
			assert ("n > i) ok", integer_min_ok (n, i, integer_number_from_native (3)))
		end

	test_integer_max
			-- <Precursor>
			-- Test {NATURAL_NUMBER}.integer_max.
		note
			testing: "covers/{INTEGER_NUMBER}.max"
			testing: "covers/{NATURAL_NUMBER}.integer_max"
		local
			n: like natural_number_to_be_tested
			i: INTEGER_NUMBER
		do
			n := natural_number_to_be_tested ∨ one
			i := integer_number_from_native (n.value.as_integer_32)
			assert ("n ≍ i", n.integer_max (i) ≍ n)
			assert ("n ≍ i ok", integer_max_ok (n, i, integer_number_from_native (3)))

			check
				small_enough: one ≤ n -- n = natural_number_to_be_tested ∨ one
			end
			i := n - one
			assert ("n > i", n.integer_max (i) ≍ n)
			assert ("n > i ok", integer_max_ok (n, i, integer_number_from_native (3)))

			i := n + one
			if i ≤ n then -- Because of an overflow
				check
					small_enough: one ≤ n -- n = natural_number_to_be_tested ∨ one
				end
				n := n - one
				i := n + one
			end
			assert ("n < i", n.integer_max (i) ≍ i)
			assert ("n < i) ok", integer_max_ok (n, i, integer_number_from_native (3)))
		end

	test_equals
			-- Test {NATURAL_NUMBER}.equals.
		note
			testing: "covers/{NATURAL_NUMBER}.equals"
		local
			n: like natural_number_to_be_tested
			m: NATURAL_NUMBER
		do
			n := natural_number_to_be_tested
			assert ("same entity", n ≍ n)
			assert ("same entity ok", equals_ok (n, n, n))

			m := natural_number_from_native (n.value)
			assert ("same_natural_number", n ≍ m)
			assert ("same_natural_number ok", equals_ok (n, m, natural_number_from_native (m.value)))

			m := natural_number_from_native (n.value + 1)
			assert ("not (n ≍ m)", not (n ≍ m))
			assert ("not (n ≍ m) ok", equals_ok (n, m, natural_number_from_native (3)))
		end

	test_unequals
			-- Test {NATURAL_NUMBER}.unequals.
		note
			testing: "covers/{NATURAL_NUMBER}.unequals"
		local
			n: like natural_number_to_be_tested
			m: NATURAL_NUMBER
		do
			n := natural_number_to_be_tested
			assert ("same entity", not (n ≭ n))
			assert ("same entity ok", unequals_ok (n, n))

			m := natural_number_from_native (n.value)
			assert ("same_natural_number", not (n ≭ n))
			assert ("same_natural_number ok", unequals_ok (n, m))

			m := natural_number_from_native (n.value + 1)
			assert ("n ≭ m", n ≭ m)
			assert ("n ≭ m ok", unequals_ok (n, m))
		end

	test_is_less
			-- Test {NATURAL_NUMBER}.is_less.
		note
			testing: "covers/{NATURAL_NUMBER}.is_less"
		local
			n: like natural_number_to_be_tested
			m: NATURAL_NUMBER
		do
			n := natural_number_to_be_tested
			m := natural_number_from_native (n.value + 1)
			if n.value ≥ m.value then -- An overflow may cause this comparison to succeed
				n := natural_number_from_native (n.value - 1)
				m := natural_number_from_native (n.value + 1)
			end
			assert ("n < m", n < m)
			assert ("n < m ok", is_less_ok (n, m, natural_number_from_native (3)))

			m := natural_number_from_native (n.value)
			assert ("not (n < m)", not (n < m))
			assert ("not (n < m) ok", is_less_ok (n, m, natural_number_from_native (3)))

			m := natural_number_from_native (n.value - 1)
			if n.value < m.value then -- An overflow may cause this comparison to succeed
				n := natural_number_from_native (n.value + 1)
				m := natural_number_from_native (n.value - 1)
			end
			assert ("again: not (n < m)", not (n < m))
			assert ("again: not (n < m) ok", is_less_ok (n, m, natural_number_from_native (3)))
		end

	test_is_less_equal
			-- Test {NATURAL_NUMBER}.is_less_equal.
		note
			testing: "covers/{NATURAL_NUMBER}.is_less_equal"
		local
			n: like natural_number_to_be_tested
			m: NATURAL_NUMBER
		do
			n := natural_number_to_be_tested
			m := natural_number_from_native (n.value)
			assert ("equal: n ≤ m", n ≤ m)
			assert ("equal: n ≤ m ok", is_less_equal_ok (n, m, natural_number_from_native (3)))

			m := natural_number_from_native (n.value + 1)
			if m.value ≤ n.value then -- An overflow may cause this comparison to succeed
				n := natural_number_from_native (n.value - 1)
				m := natural_number_from_native (n.value + 1)
			end
			assert ("less: n ≤ m", n ≤ m)
			assert ("less: n ≤ m ok", is_less_equal_ok (n, m, natural_number_from_native (3)))

			m := natural_number_from_native (n.value - 1)
			if m.value ≥ n.value then -- An overflow may cause this comparison to succeed
				n := natural_number_from_native (n.value + 1)
				m := natural_number_from_native (n.value - 1)
			end
			assert ("not (n ≤ m)", not (n ≤ m))
			assert ("not (n ≤ m) ok", is_less_equal_ok (n, m, natural_number_from_native (3)))
		end

	test_is_greater
			-- Test {NATURAL_NUMBER}.is_greater.
		note
			testing: "covers/{NATURAL_NUMBER}.is_greater"
		local
			n: like natural_number_to_be_tested
			m: NATURAL_NUMBER
		do
			n := natural_number_to_be_tested
			m := natural_number_from_native (n.value - 1)
			if n.value ≤ m.value then -- An overflow may cause this comparison to succeed
				n := natural_number_from_native (n.value + 1)
				m := natural_number_from_native (n.value - 1)
			end
			assert ("n > m", n > m)
			assert ("n > m ok", is_greater_ok (n, m, natural_number_from_native (3)))

			m := natural_number_from_native (n.value)
			assert ("equal: not (n > m)", not (n > m))
			assert ("equal: not (n > m) ok", is_greater_ok (n, m, natural_number_from_native (3)))

			m := natural_number_from_native (n.value + 1)
			if n.value ≥ m.value then -- An overflow may cause this comparison to succeed
				n := natural_number_from_native (n.value - 1)
				m := natural_number_from_native (n.value + 1)
			end
			assert ("less: not (n > m)", not (n > m))
			assert ("again: not (n > m) ok", is_greater_ok (n, m, natural_number_from_native (3)))
		end

	test_is_greater_equal
			-- Test {NATURAL_NUMBER}.is_greater_equal.
		note
			testing: "covers/{NATURAL_NUMBER}.is_greater_equal"
		local
			n: like natural_number_to_be_tested
			m: NATURAL_NUMBER
		do
			n := natural_number_to_be_tested
			m := natural_number_from_native (n.value)
			assert ("equal: n ≥ m", n ≥ m)
			assert ("equal: n ≥ m ok", is_greater_equal_ok (n, m, natural_number_from_native (3)))

			m := natural_number_from_native (n.value - 1)
			if m.value ≥ n.value then -- An overflow may cause this comparison to succeed
				n := natural_number_from_native (n.value + 1)
				m := natural_number_from_native (n.value - 1)
			end
			assert ("greater: n ≥ m", n ≥ m)
			assert ("greater: n ≥ m ok", is_greater_equal_ok (n, m, natural_number_from_native (3)))

			m := natural_number_from_native (n.value + 1)
			if m.value ≤ n.value then -- An overflow may cause this comparison to succeed
				n := natural_number_from_native (n.value - 1)
				m := natural_number_from_native (n.value + 1)
			end
			assert ("not (n ≥ m)", not (n ≥ m))
			assert ("not (n ≥ m) ok", is_greater_equal_ok (n, m, natural_number_from_native (3)))
		end

	test_min
			-- Test {NATURAL_NUMBER}.min.
		note
			testing: "covers/{NATURAL_NUMBER}.min"
		local
			n: like natural_number_to_be_tested
			m: NATURAL_NUMBER
		do
			n := natural_number_to_be_tested
			m := natural_number_from_native (n.value)
			assert ("n ≍ m", (n ∧ m) ≍ n)
			assert ("n ≍ m ok", min_ok (n, m, natural_number_from_native (3)))

			m := natural_number_from_native (n.value + 1)
			if m.value ≤ n.value then -- An overflow may cause this comparison to succeed
				n := natural_number_from_native (n.value - 1)
				m := natural_number_from_native (n.value + 1)
			end
			assert ("n < m", (n ∧ m) ≍ n)
			assert ("n < m ok", min_ok (n, m, natural_number_from_native (3)))

			m := natural_number_from_native (n.value - 1)
			if m.value ≥ n.value then -- An overflow may cause this comparison to succeed
				n := natural_number_from_native (n.value + 1)
				m := natural_number_from_native (n.value - 1)
			end
			assert ("n > m", (n ∧ m) ≍ m)
			assert ("n > m) ok", min_ok (n, m, natural_number_from_native (3)))
		end

	test_max
			-- Test {NATURAL_NUMBER}.max.
		note
			testing: "covers/{NATURAL_NUMBER}.max"
		local
			n: like natural_number_to_be_tested
			m: NATURAL_NUMBER
		do
			n := natural_number_to_be_tested
			m := natural_number_from_native (n.value)
			assert ("n ≍ m", (n ∨ m) ≍ n)
			assert ("n ≍ m ok", max_ok (n, m, natural_number_from_native (3)))

			m := natural_number_from_native (n.value - 1)
			if m.value ≥ n.value then -- An overflow may cause this comparison to succeed
				n := natural_number_from_native (n.value + 1)
				m := natural_number_from_native (n.value - 1)
			end
			assert ("n > m", (n ∨ m) ≍ n)
			assert ("n > m ok", max_ok (n, m, natural_number_from_native (3)))

			m := natural_number_from_native (n.value + 1)
			if m.value ≤ n.value then -- An overflow may cause this comparison to succeed
				n := natural_number_from_native (n.value - 1)
				m := natural_number_from_native (n.value + 1)
			end
			assert ("n < m", (n ∨ m) ≍ m)
			assert ("n < m) ok", max_ok (n, m, natural_number_from_native (3)))
		end

feature -- Test routines (Relationship)

	test_multipliable
			-- <Precursor>
			-- Test {NATURAL_NUMBER}.multipliable.
		note
			testing: "covers/{RATIONAL_NUMBER}.multipliable"
			testing: "covers/{INTEGER_NUMBER}.multipliable"
			testing: "covers/{NATURAL_NUMBER}.multipliable"
		local
			n: like natural_number_to_be_tested
			pq: RATIONAL_NUMBER
		do
			n := natural_number_from_native (7) -- Hope our implementation does not overflow here.
			pq := rational_number_from_pair (5, 3)
			check
				good_divisor: one.integer_divisible (gcd (pq.p, one)) -- One /= 0
				good_divisor2: pq.q.divisible (gcd (n, pq.q)) -- pq2.q /= 0
			end
			assert (
				"when does not overflow", not n.integer_product_overflows (one.integer_quotient (gcd (pq.p, one)), pq.q // gcd (n, pq.q)) ⇒ n.multipliable (pq)
				)
			assert ("when does not overflow ok", multipliable_ok (n, pq))

			if n.integer_max_value_exists then
				check
					is_natural: (n.integer_min_value // two).abs.is_natural -- (n.integer_min_value // two).abs > 0
				end
				n := (n.integer_min_value // two).abs.to_natural_number -- Our implementation must overflow here.
			end
			pq := rational_number_from_pair (5, 4)
			check
				good_divisor: one.integer_divisible (gcd (pq.p, one)) -- One /= 0
				good_divisor2: pq.q.divisible (gcd (n, pq.q)) -- pq2.q /= 0
			end
			assert (
				"when is not multipliable", not n.multipliable (pq) ⇒ n.integer_product_overflows (one.integer_quotient (gcd (pq.p, one)), pq.q // gcd (n, pq.q))
				)
			assert ("when is not multipliable ok", multipliable_ok (n, pq))
		end

	test_rational_divisible
			-- <Precursor>
			-- Test {NATURAL_NUMBER}.rational_divisible.
		note
			testing: "covers/{RATIONAL_NUMBER}.divisible"
			testing: "covers/{INTEGER_NUMBER}.rational_divisible"
			testing: "covers/{NATURAL_NUMBER}.rational_divisible"
		local
			n: like natural_number_to_be_tested
			pq: RATIONAL_NUMBER
		do
			n := natural_number_from_native (7) -- Hope our implementation does not overflow here.
			pq := rational_number_from_pair (3, 5)
			check
				good_divisor: one.integer_divisible (gcd (pq.q, one))
				good_divisor2: pq ≭ zero ⇒ pq.p.divisible (gcd (n, pq.p))
			end
			assert (
				"when does not overflow",
				pq ≭ zero and then not n.integer_product_overflows (one.integer_quotient (gcd (pq.q, one)), pq.p // gcd (n, pq.p)) ⇒ n.rational_divisible (pq)
				)

			if n.integer_min_value_exists then
				check
					is_natural: (n.integer_min_value // two).abs.is_natural -- (n.integer_min_value / two).abs > 0
				end
				n := (n.integer_min_value // two).abs.to_natural_number -- Our implementation must overflow here.
			end
			pq := rational_number_from_pair (5, 4)
			assert (
				"when overflows",
				not n.rational_divisible (pq) ⇒ pq ≍ zero or else n.integer_product_overflows (one.integer_quotient (gcd (pq.q, one)), pq.p // gcd (n, pq.p))
				)
		end

	test_integer_divides
			-- <Precursor>
			-- Test {NATURAL_NUMBER}.integer_divides.
		note
			testing: "covers/{INTEGER_NUMBER}.divides"
			testing: "covers/{NATURAL_NUMBER}.integer_divides"
		local
			n: like natural_number_to_be_tested
			i: INTEGER_NUMBER
		do
			i := integer_number_from_native (6)
			n := natural_number_from_native (3)
			assert ("n | i", n.integer_divides (i))
			assert ("n | i ok", integer_divides_ok (n, i, integer_number_from_native (2)))
			i := i + one
			assert ("not (n | i)", not n.integer_divides (i))
			assert ("not (n | i) ok", integer_divides_ok (n, i, integer_number_from_native (2)))
		end

	test_divisible
			-- Test {NATURAL_NUMBER}.divisible.
		note
			testing: "covers/{NATURAL_NUMBER}.divisible"
		local
			n: like natural_number_to_be_tested
			m: NATURAL_NUMBER
		do
			n := natural_number_to_be_tested
			m := natural_number_from_native (5)
			assert ("n.divisible (m)", n.divisible (m))

			m := m.zero
			assert ("not n.divisible (m)", not n.divisible (m))
		end

	test_divides
			-- Test {NATURAL_NUMBER}.divides.
		note
			testing: "covers/{NATURAL_NUMBER}.divides"
		local
			n: like natural_number_to_be_tested
			m: NATURAL_NUMBER
		do
			m := natural_number_from_native (6)
			n := natural_number_from_native (3)
			assert ("n | m", n | m)
			assert ("n | m ok", divides_ok (n, m, natural_number_from_native (2)))

			m := m + one
			assert ("not (n | m)", not (n | m))
			assert ("not (n | m) ok", divides_ok (n, m, natural_number_from_native (2)))
		end

feature -- Test routines (Operation)

	test_rational_product
			-- <Precursor>
			-- Test {NATURAL_NUMBER}.rational_product.
		note
			testing: "covers/{RATIONAL_NUMBER}.product"
			testing: "covers/{INTEGER_NUMBER}.rational_product"
			testing: "covers/{NATURAL_NUMBER}.rational_product"
		local
			n: like natural_number_to_be_tested
			pq: RATIONAL_NUMBER
		do
			n := natural_number_from_native (7)
			pq := rational_number_from_pair (5, 3)
			assert ("product", n.multipliable (n) ⇒ n.rational_product (pq) ≍ rational_number_from_pair (35, 3))
			assert ("product_ok", rational_product_ok (n, pq))
		end

	test_rational_quotient
			-- <Precursor>
			-- Test {NATURAL_NUMBER}.rational_quotient.
		note
			testing: "covers/{RATIONAL_NUMBER}.quotient"
			testing: "covers/{INTEGER_NUMBER}.rational_quotient"
			testing: "covers/{NATURAL_NUMBER}.rational_quotient"
		local
			n: like natural_number_to_be_tested
			pq: RATIONAL_NUMBER
		do
			n := natural_number_from_native (7)
			pq := rational_number_from_pair (3, 5)
			check
				good_divisor: n.rational_divisible (pq)
			end
			assert ("quotient", n.rational_quotient (pq) ≍ rational_number_from_pair (3, 35))
			assert ("quotient_ok", quotient_ok (n))
		end

	test_integer_minus
			-- <Precursor>
			-- Test {NATURAL_NUMBER}.integer_minus.
		note
			testing: "covers/{INTEGER_NUMBER}.minus"
			testing: "covers/{NATURAL_NUMBER}.integer_minus"
		local
			n: like natural_number_to_be_tested
			i: INTEGER_NUMBER
		do
			n := natural_number_to_be_tested ∨ one
			check
				small_enough: one ≤ n -- n = natural_number_to_be_tested ∨ one
			end
			i := n - one
			check
				small_enough: i ≤ n
			end
			assert ("minus", attached n.integer_minus (i))
			assert ("minus ok", integer_minus_ok (n, i, integer_number_from_native (3)))
		end

	test_plus
			-- Test {NATURAL_NUMBER}.plus.
		note
			testing: "covers/{NATURAL_NUMBER}.plus"
		local
			n: like natural_number_to_be_tested
			m: NATURAL_NUMBER
		do
			n := natural_number_to_be_tested
			m := natural_number_from_native (1)
			assert ("plus", attached (n + m))
			assert ("plus_ok", plus_ok (n, m, natural_number_from_native (3)))
		end

	test_identity
			-- Test {NATURAL_NUMBER}.identity.
		note
			testing: "covers/{NATURAL_NUMBER}.identity"
		local
			n: like natural_number_to_be_tested
		do
			n := natural_number_to_be_tested
			assert ("identity", attached (+ n))
			assert ("identity_ok", identity_ok (n))
		end

	test_minus
			-- Test {NATURAL_NUMBER}.minus.
		note
			testing: "covers/{NATURAL_NUMBER}.minus"
		local
			n: like natural_number_to_be_tested
			m: NATURAL_NUMBER
		do
			n := natural_number_to_be_tested
			m := natural_number_from_native (n.value - 1)
			if m.value > n.value then -- An overflow may cause this comparison to succeed
				n := natural_number_from_native (n.value + 1)
				m := natural_number_from_native (n.value - 1)
			end
			check
				small_enough: m ≤ n -- m = n - 1
			end
			assert ("minus", attached (n - m))
			assert ("minus ok", minus_ok (n, m, natural_number_from_native (3)))
		end

	test_product
			-- Test {NATURAL_NUMBER}.product.
		note
			testing: "covers/{NATURAL_NUMBER}.product"
		local
			n: like natural_number_to_be_tested
			m: NATURAL_NUMBER
		do
			n := natural_number_to_be_tested
			m := natural_number_from_native (2)
			assert ("product", attached (n ⋅ m))
			assert ("product ok", product_ok (n, m, natural_number_from_native (2)))
		end

	test_quotient
			-- <Precursor>
			-- Test {NATURAL_NUMBER}.quotient.
		note
			testing: "covers/{INTEGER_NUMBER}.quotient"
			testing: "covers/{NATURAL_NUMBER}.quotient"
		local
			n: like natural_number_to_be_tested
			i: INTEGER_NUMBER
		do
			n := natural_number_from_native (7)
			i := integer_number_from_native (94)
			check
				good_divisor: n.integer_divisible (i) -- i /= 0
			end
			assert ("quotient", (n / i) ≍ rational_number_from_pair (7, 94))
			assert ("quotient_ok", quotient_ok (n))
		end

	test_natural_quotient
			-- Test {NATURAL_NUMBER}.natural_quotient.
		note
			testing: "covers/{NATURAL_NUMBER}.natural_quotient"
		local
			n: like natural_number_to_be_tested
			m: NATURAL_NUMBER
		do
			n := natural_number_to_be_tested
			m := natural_number_from_native (2)
			check
				n.divisible (m) -- m /= 0
			end
			assert ("natural_quotient", attached (n // m))
			assert ("natural_quotient ok", natural_quotient_ok (n, m))
		end

	test_natural_remainder
			-- Test {NATURAL_NUMBER}.natural_remainder.
		note
			testing: "covers/{NATURAL_NUMBER}.natural_remainder"
		local
			n: like natural_number_to_be_tested
			m: NATURAL_NUMBER
		do
			n := natural_number_to_be_tested
			m := natural_number_from_native (2)
			check
				n.divisible (m) -- m /= 0
			end
			assert ("natural_remainder", attached (n \\ m))
			assert ("natural_remainder ok", natural_remainder_ok (n, m))
		end

feature -- Properties (Membership)

	is_not_in_ok (n: NATURAL_NUMBER; s: SET [NATURAL_NUMBER]): BOOLEAN
			-- Do the properties verified within number theory hold for {NATURAL_NUMBER}.is_not_in?
		do
			check
				another_definition: n ∉ s = s ∌ n
			then
				Result := True
			end
		end

feature -- Properties (Access)

	sign_ok (n: NATURAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {NATURAL_NUMBER}.sign?
		do
			check
				non_negative: n.sign ≥ zero
			then
				Result := True
			end
		end

feature -- Properties (Comparison)

	equals_ok (n, m, l: NATURAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {NATURAL_NUMBER}.equals?
		do
			check
				reflexive: n ≍ n
				symmetric: n ≍ m ⇒ m ≍ n
				transitive: n ≍ m and m ≍ l ⇒ n ≍ l
				euclidian: n ≍ m and n ≍ l ⇒ m ≍ l
			then
				Result := True
			end
		end

	unequals_ok (n, m: NATURAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {NATURAL_NUMBER}.unequals?
		do
			check
				alternate_definition: n ≭ m = (n.value /= m.value)
				irreflexive: not (n ≭ n)
			then
				Result := True
			end
		end

	is_less_ok (n, m, l: NATURAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {NATURAL_NUMBER}.is_less?
		do
			check
				irreflexive: not (n < n)
				asymmetric: n < m ⇒ not (m < n)
				transitive: n < m and m < l ⇒ n < l
			then
				Result := True
			end
		end

	is_less_equal_ok (n, m, l: NATURAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {NATURAL_NUMBER}.is_less_equal?
		do
			check
				alternate_definition: n ≤ m = (n.value ≤ m.value)
				reflexive: n ≤ n
				transitive: n ≤ m and m ≤ l ⇒ n ≤ l
				antisymmetric: n ≤ m and m ≤ n ⇒ n ≍ m
			then
				Result := True
			end
		end

	is_greater_ok (n, m, l: NATURAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {NATURAL_NUMBER}.is_greater?
		do
			check
				alternate_definition: n > m = (n.value > m.value)
				yet_another_definition: n > m = not (n ≤ m)
				irreflexive: not (n > n)
				asymmetric: n > m ⇒ not (m > n)
				transitive: n > m and m > l ⇒ n > l
			then
				Result := True
			end
		end

	is_greater_equal_ok (n, m, l: NATURAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {NATURAL_NUMBER}.is_greater_equal?
		do
			check
				alternate_definition: n ≥ m = (n.value ≥ m.value)
				yet_another_definition: n ≥ m = not (n < m)
				reflexive: n ≥ n
				transitive: n ≥ m and m ≥ l ⇒ n ≥ l
				antisymmetric: n ≥ m and m ≥ n ⇒ n ≍ m
			then
				Result := True
			end
		end

	min_ok (n, m, l: NATURAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {NATURAL_NUMBER}.min?
		do
			check
				idempotent: (n ∧ n) ≍ n
				commutative: (n ∧ m) ≍ (m ∧ n)
				associative: ((n ∧ m) ∧ l) ≍ (n ∧ (m ∧ l))
			then
				Result := True
			end
		end

	max_ok (n, m, l: NATURAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {NATURAL_NUMBER}.max?
		do
			check
				idempotent: (n ∨ n) ≍ n
				commutative: (n ∨ m) ≍ (m ∨ n)
				associative: ((n ∨ m) ∨ l) ≍ (n ∨ (m ∨ l))
			then
				Result := True
			end
		end

feature -- Properties (Relationship)

	divides_ok (n, m, l: NATURAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {NATURAL_NUMBER}.divides?
		do
			check
				quasi_reflexive: n ≭ zero ⇒ n | n
				transitive: n | m and m | l ⇒ n | l
				antisymmetric: n | m and m | n ⇒ n ≍ m
			then
				Result := True
			end
		end

feature -- Properties (Operation)

	plus_ok (n, m, l: NATURAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {NATURAL_NUMBER}.plus?
		do
			check
				neutral_left_term: (zero + n) ≍ n
				neutral_right_term: (n + zero) ≍ n
				commutative: (n + m) ≍ (m + n)
				associative: ((n + m) + l) ≍ (n + (m + l))
			then
				Result := True
			end
		end

	identity_ok (n: NATURAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {NATURAL_NUMBER}.identity?
		do
			check
				stable: + + n ≍ n
				as_left_term: + n ≍ (n + zero)
				as_right_term: + n ≍ (zero + n)
			then
				Result := True
			end
		end

	minus_ok (n, m, l: NATURAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {NATURAL_NUMBER}.minus?
		do
			check
				zero_small_enough: zero ≤ n -- By definition.
				neutral_subtrahend: (n - zero) ≍ n
				oppositely_homomorphic: m ≤ n and l ≤ n ⇒ (l ≤ m ⇒ (n - l) ≥ (n - m))
				oppositely_isomorphic: m ≤ n and l ≤ n ⇒ (l < m ⇒ n - l > n - m)
			then
				Result := True
			end
		end

	product_ok (n, m, l: NATURAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {NATURAL_NUMBER}.product?
		do
			check
				neutral_left_factor: one ⋅ n ≍ n
				neutral_right_factor: n ⋅ one ≍ n
				absorbing_left_factor: zero ⋅ n ≍ zero
				absorbing_right_factor: n ⋅ zero ≍ zero
				commutative: (n ⋅ m) ≍ (m ⋅ n)
				associative: ((n ⋅ m) ⋅ l) ≍ (n ⋅ (m ⋅ l))
			then
				Result := True
			end
		end

	natural_quotient_ok (n, m: NATURAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {NATURAL_NUMBER}.natural_quotient?
		do
			check
				absorbing_dividend: zero.divisible (n) ⇒ (zero // n) ≍ zero
				good_divisor: n.divisible (one) -- one /= 0
				neutral_divisor: (n // one) ≍ n
				related_to_remainder: n.divisible (m) ⇒ n ≍ ((m ⋅ (n // m)) + (n \\ m))
			then
				Result := True
			end
		end

	natural_remainder_ok (n, m: NATURAL_NUMBER): BOOLEAN
			-- Do the properties verified within number theory hold for {NATURAL_NUMBER}.natural_remainder?
		do
			check
				absorbing_dividend: n ≍ zero and n.divisible (m) ⇒ (n \\ m) ≍ zero
				upper_bounded: n.divisible (m) ⇒ (n \\ m) < m
				related_to_quotient: n.divisible (m) ⇒ n ≍ ((m ⋅ (n // m)) + (n \\ m))
			then
				Result := True
			end
		end

feature -- Factory (element to be tested)

	natural_number_to_be_tested: NATURAL_NUMBER
			-- Natural number meant to be under tests
		deferred
		end

feature -- Conversion

	natural_number_from_native (v: like native_natural_anchor): NATURAL_NUMBER
			-- Natural number whose value is adjusted from `v'
		deferred
		ensure
			adjusted_value: Result.value = natural_number_to_be_tested.adjusted_value (v)
		end

feature -- Anchor

	native_natural_anchor: NATURAL
			-- Anchor for the native representation of the value of a natural number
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
