note
	description: "Generated tests created by AutoTest."
	author: "Testing tool"

class
	NEW_TEST_SET_014

inherit
	EQA_GENERATED_TEST_SET

feature -- Test routines

	generated_test_1
		note
			testing: "type/generated"
			testing: "covers/{EFFECTIVE_SET}.element_is_not_in"
		local
			v_2: EFFECTIVE_SET [detachable separate ANY]
			v_3: detachable ANY
			v_4: detachable ANY
			v_5: detachable ANY
			v_6: detachable ANY
			v_7: detachable separate ANY
			v_8: detachable ANY
			v_9: detachable ANY
			v_16: EFFECTIVE_SET [detachable separate ANY]
			v_17: detachable ANY
			v_22: REFERENCE_EQUALITY [detachable separate ANY]
			v_23: EFFECTIVE_SET [detachable separate ANY]
			v_24: EFFECTIVE_SET [ELEMENT]
			v_25: detachable ANY
		do
			execute_safe (agent: EFFECTIVE_SET [detachable separate ANY]
				do
					create {EFFECTIVE_SET [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_SET [detachable separate ANY]} last_object as l_ot1 then
				v_2 := l_ot1
			end
			execute_safe (agent v_2.given_element_anchor)
			v_3 := last_object
			execute_safe (agent v_2.universe_anchor)
			v_4 := last_object
			execute_safe (agent v_2.eq)
			v_5 := last_object
			execute_safe (agent v_2.superset_anchor)
			v_6 := last_object
			execute_safe (agent: detachable separate ANY
				do
					create {detachable separate ANY} Result
				end)
			if attached {detachable separate ANY} last_object as l_ot2 then
				v_7 := l_ot2
			end
			execute_safe (agent v_2.has (v_7))
			v_8 := last_object
			execute_safe (agent v_2.debug_output)
			v_9 := last_object
			execute_safe (agent: EFFECTIVE_SET [detachable separate ANY]
				do
					create {EFFECTIVE_SET [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_SET [detachable separate ANY]} last_object as l_ot3 then
				v_16 := l_ot3
			end
			execute_safe (agent v_16.subset)
			v_17 := last_object
			execute_safe (agent: REFERENCE_EQUALITY [detachable separate ANY]
				do
					create {REFERENCE_EQUALITY [detachable separate ANY]} Result
				end)
			check attached {REFERENCE_EQUALITY [detachable separate ANY]} last_object as l_ot4 then
				v_22 := l_ot4
			end
			execute_safe (agent (a_arg1: EFFECTIVE_SET [detachable separate ANY]; a_arg2: REFERENCE_EQUALITY [detachable separate ANY]; a_arg3: EFFECTIVE_SET [detachable separate ANY]): EFFECTIVE_SET [detachable separate ANY]
				do
					create {EFFECTIVE_SET [detachable separate ANY]} Result.make_extended (a_arg1, a_arg2, a_arg3)
				end (v_16, v_22, v_2))
			check attached {EFFECTIVE_SET [detachable separate ANY]} last_object as l_ot5 then
				v_23 := l_ot5
			end
			execute_safe (agent: EFFECTIVE_SET [ELEMENT]
				do
					create {EFFECTIVE_SET [ELEMENT]} Result
				end)
			check attached {EFFECTIVE_SET [ELEMENT]} last_object as l_ot6 then
				v_24 := l_ot6
			end

				-- Final routine call
			set_is_recovery_enabled (False)
			execute_safe (agent v_23.element_is_not_in (v_24))
			v_25 := last_object
		end

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"
end

