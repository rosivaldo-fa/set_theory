note
	description: "Generated tests created by AutoTest."
	author: "Testing tool"

class
	NEW_TEST_SET_025

inherit
	EQA_GENERATED_TEST_SET

feature -- Test routines

	generated_test_1
		note
			testing: "type/generated"
			testing: "covers/{EFFECTIVE_SET_FAMILY}.is_in"
		local
			v_14: REFERENCE_EQUALITY [detachable separate ANY]
			v_21: EFFECTIVE_SET [detachable separate ANY]
			v_22: REFERENCE_EQUALITY [detachable separate ANY]
			v_30: EFFECTIVE_SET_FAMILY [detachable separate ANY]
			v_31: EFFECTIVE_SET [detachable separate ANY]
			v_32: detachable ANY
			v_36: detachable ANY
			v_59: EFFECTIVE_SET [SET [SET [detachable separate ANY]]]
			v_60: detachable ANY
		do
			execute_safe (agent: REFERENCE_EQUALITY [detachable separate ANY]
				do
					create {REFERENCE_EQUALITY [detachable separate ANY]} Result
				end)
			check attached {REFERENCE_EQUALITY [detachable separate ANY]} last_object as l_ot1 then
				v_14 := l_ot1
			end
			execute_safe (agent: EFFECTIVE_SET [detachable separate ANY]
				do
					create {EFFECTIVE_SET [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_SET [detachable separate ANY]} last_object as l_ot2 then
				v_21 := l_ot2
			end
			execute_safe (agent: REFERENCE_EQUALITY [detachable separate ANY]
				do
					create {REFERENCE_EQUALITY [detachable separate ANY]} Result
				end)
			check attached {REFERENCE_EQUALITY [detachable separate ANY]} last_object as l_ot3 then
				v_22 := l_ot3
			end
			execute_safe (agent: EFFECTIVE_SET_FAMILY [detachable separate ANY]
				do
					create {EFFECTIVE_SET_FAMILY [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_SET_FAMILY [detachable separate ANY]} last_object as l_ot4 then
				v_30 := l_ot4
			end
			execute_safe (agent (a_arg1: REFERENCE_EQUALITY [detachable separate ANY]; a_arg2: REFERENCE_EQUALITY [detachable separate ANY]; a_arg3: EFFECTIVE_SET [detachable separate ANY]): EFFECTIVE_SET [detachable separate ANY]
				do
					create {EFFECTIVE_SET [detachable separate ANY]} Result.make_extended (a_arg1, a_arg2, a_arg3)
				end (v_14, v_22, v_21))
			check attached {EFFECTIVE_SET [detachable separate ANY]} last_object as l_ot5 then
				v_31 := l_ot5
			end
			execute_safe (agent v_30.prunned (v_31))
			v_32 := last_object
			execute_safe (agent v_30.eq)
			v_36 := last_object
			execute_safe (agent: EFFECTIVE_SET [SET [SET [detachable separate ANY]]]
				do
					create {EFFECTIVE_SET [SET [SET [detachable separate ANY]]]} Result
				end)
			check attached {EFFECTIVE_SET [SET [SET [detachable separate ANY]]]} last_object as l_ot6 then
				v_59 := l_ot6
			end

				-- Final routine call
			set_is_recovery_enabled (False)
			execute_safe (agent v_30.is_in (v_59))
			v_60 := last_object
		end

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"
end

