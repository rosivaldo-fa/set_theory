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
			test_integer_is_less,
			test_integer_is_less_equal,
			test_integer_is_greater,
			test_integer_is_greater_equal,
			test_integer_three_way_comparison,
			test_integer_min,
			test_integer_max,
			test_integer_divides,
			test_integer_minus,
			test_is_natural,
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
