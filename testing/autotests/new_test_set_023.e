note
	description: "Generated tests created by AutoTest."
	author: "Testing tool"

class
	NEW_TEST_SET_023

inherit
	EQA_GENERATED_TEST_SET

feature -- Test routines

	generated_test_1
		note
			testing: "type/generated"
			testing: "covers/{EFFECTIVE_SET_FAMILY}.is_not_in"
		local
			v_2: EFFECTIVE_SET_FAMILY [detachable separate ANY]
			v_3: detachable ANY
			v_4: EFFECTIVE_SET [ELEMENT]
			v_5: detachable ANY
			v_6: detachable ANY
			v_7: detachable ANY
			v_8: EFFECTIVE_SET_FAMILY [detachable separate ANY]
			v_9: detachable ANY
			v_10: detachable ANY
			v_11: detachable ANY
			v_16: detachable ANY
			v_26: EFFECTIVE_SET [SET [SET [detachable separate ANY]]]
			v_27: detachable ANY
		do
			execute_safe (agent: EFFECTIVE_SET_FAMILY [detachable separate ANY]
				do
					create {EFFECTIVE_SET_FAMILY [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_SET_FAMILY [detachable separate ANY]} last_object as l_ot1 then
				v_2 := l_ot1
			end
			execute_safe (agent v_2.out)
			v_3 := last_object
			execute_safe (agent: EFFECTIVE_SET [ELEMENT]
				do
					create {EFFECTIVE_SET [ELEMENT]} Result
				end)
			check attached {EFFECTIVE_SET [ELEMENT]} last_object as l_ot2 then
				v_4 := l_ot2
			end
			execute_safe (agent v_2.element_is_in (v_4))
			v_5 := last_object
			execute_safe (agent v_2.universe)
			v_6 := last_object
			execute_safe (agent v_2.has (v_2))
			v_7 := last_object
			execute_safe (agent: EFFECTIVE_SET_FAMILY [detachable separate ANY]
				do
					create {EFFECTIVE_SET_FAMILY [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_SET_FAMILY [detachable separate ANY]} last_object as l_ot3 then
				v_8 := l_ot3
			end
			execute_safe (agent v_8.superfamily_anchor)
			v_9 := last_object
			execute_safe (agent v_8.given_element_anchor)
			v_10 := last_object
			execute_safe (agent v_8.element_is_not_in (v_2))
			v_11 := last_object
			execute_safe (agent v_8.is_universe)
			v_16 := last_object
			execute_safe (agent: EFFECTIVE_SET [SET [SET [detachable separate ANY]]]
				do
					create {EFFECTIVE_SET [SET [SET [detachable separate ANY]]]} Result
				end)
			check attached {EFFECTIVE_SET [SET [SET [detachable separate ANY]]]} last_object as l_ot4 then
				v_26 := l_ot4
			end

				-- Final routine call
			set_is_recovery_enabled (False)
			execute_safe (agent v_8.is_not_in (v_26))
			v_27 := last_object
		end

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"
end

