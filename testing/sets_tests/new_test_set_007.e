note
	description: "Generated tests created by AutoTest."
	author: "Testing tool"

class
	NEW_TEST_SET_007

inherit
	EQA_GENERATED_TEST_SET

feature -- Test routines

	generated_test_1
		note
			testing: "type/generated"
			testing: "covers/{REFERENCE_EQUALITY}.is_not_in"
		local
			v_7: REFERENCE_EQUALITY [ELEMENT]
			v_10: REFERENCE_EQUALITY [detachable separate ANY]
			v_11: REFERENCE_EQUALITY [detachable separate ANY]
			v_12: EFFECTIVE_SET [ELEMENT]
			v_13: EFFECTIVE_SET [ELEMENT]
			v_14: detachable ANY
		do
			execute_safe (agent: REFERENCE_EQUALITY [ELEMENT]
				do
					create {REFERENCE_EQUALITY [ELEMENT]} Result
				end)
			check attached {REFERENCE_EQUALITY [ELEMENT]} last_object as l_ot1 then
				v_7 := l_ot1
			end
			execute_safe (agent: REFERENCE_EQUALITY [detachable separate ANY]
				do
					create {REFERENCE_EQUALITY [detachable separate ANY]} Result
				end)
			check attached {REFERENCE_EQUALITY [detachable separate ANY]} last_object as l_ot2 then
				v_10 := l_ot2
			end
			execute_safe (agent: REFERENCE_EQUALITY [detachable separate ANY]
				do
					create {REFERENCE_EQUALITY [detachable separate ANY]} Result
				end)
			check attached {REFERENCE_EQUALITY [detachable separate ANY]} last_object as l_ot3 then
				v_11 := l_ot3
			end
			execute_safe (agent: EFFECTIVE_SET [ELEMENT]
				do
					create {EFFECTIVE_SET [ELEMENT]} Result
				end)
			check attached {EFFECTIVE_SET [ELEMENT]} last_object as l_ot4 then
				v_12 := l_ot4
			end
			execute_safe (agent (a_arg1: REFERENCE_EQUALITY [detachable separate ANY]; a_arg2: REFERENCE_EQUALITY [ELEMENT]; a_arg3: EFFECTIVE_SET [ELEMENT]): EFFECTIVE_SET [ELEMENT]
				do
					create {EFFECTIVE_SET [ELEMENT]} Result.make_extended (a_arg1, a_arg2, a_arg3)
				end (v_10, v_7, v_12))
			check attached {EFFECTIVE_SET [ELEMENT]} last_object as l_ot5 then
				v_13 := l_ot5
			end

				-- Final routine call
			set_is_recovery_enabled (False)
			execute_safe (agent v_11.is_not_in (v_13))
			v_14 := last_object
		end

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"
end

