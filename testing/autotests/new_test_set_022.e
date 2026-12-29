note
	description: "Generated tests created by AutoTest."
	author: "Testing tool"

class
	NEW_TEST_SET_022

inherit
	EQA_GENERATED_TEST_SET

feature -- Test routines

	generated_test_1
		note
			testing: "type/generated"
			testing: "covers/{EFFECTIVE_SET_FAMILY}.make_extended"
		local
			v_21: EFFECTIVE_SET [detachable separate ANY]
			v_22: REFERENCE_EQUALITY [SET [detachable separate ANY]]
			v_23: EFFECTIVE_SET_FAMILY [detachable separate ANY]
			v_24: EFFECTIVE_SET_FAMILY [detachable separate ANY]
		do
			execute_safe (agent: EFFECTIVE_SET [detachable separate ANY]
				do
					create {EFFECTIVE_SET [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_SET [detachable separate ANY]} last_object as l_ot1 then
				v_21 := l_ot1
			end
			execute_safe (agent: REFERENCE_EQUALITY [SET [detachable separate ANY]]
				do
					create {REFERENCE_EQUALITY [SET [detachable separate ANY]]} Result
				end)
			check attached {REFERENCE_EQUALITY [SET [detachable separate ANY]]} last_object as l_ot2 then
				v_22 := l_ot2
			end
			execute_safe (agent: EFFECTIVE_SET_FAMILY [detachable separate ANY]
				do
					create {EFFECTIVE_SET_FAMILY [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_SET_FAMILY [detachable separate ANY]} last_object as l_ot3 then
				v_23 := l_ot3
			end

				-- Final routine call
			set_is_recovery_enabled (False)
			execute_safe (agent (a_arg1: EFFECTIVE_SET [detachable separate ANY]; a_arg2: REFERENCE_EQUALITY [SET [detachable separate ANY]]; a_arg3: EFFECTIVE_SET_FAMILY [detachable separate ANY]): EFFECTIVE_SET_FAMILY [detachable separate ANY]
				do
					create {EFFECTIVE_SET_FAMILY [detachable separate ANY]} Result.make_extended (a_arg1, a_arg2, a_arg3)
				end (v_21, v_22, v_23))
			check attached {EFFECTIVE_SET_FAMILY [detachable separate ANY]} last_object as l_ot4 then
				v_24 := l_ot4
			end
		end

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"
end

