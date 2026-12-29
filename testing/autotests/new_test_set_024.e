note
	description: "Generated tests created by AutoTest."
	author: "Testing tool"

class
	NEW_TEST_SET_024

inherit
	EQA_GENERATED_TEST_SET

feature -- Test routines

	generated_test_1
		note
			testing: "type/generated"
			testing: "covers/{EFFECTIVE_SET_FAMILY}.extended"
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
			v_14: REFERENCE_EQUALITY [detachable separate ANY]
			v_16: detachable ANY
			v_21: EFFECTIVE_SET [detachable separate ANY]
			v_22: REFERENCE_EQUALITY [detachable separate ANY]
			v_26: EFFECTIVE_SET [SET [SET [detachable separate ANY]]]
			v_27: detachable ANY
			v_30: EFFECTIVE_SET_FAMILY [detachable separate ANY]
			v_31: EFFECTIVE_SET [detachable separate ANY]
			v_32: detachable ANY
			v_33: detachable ANY
			v_35: detachable ANY
			v_36: detachable ANY
			v_45: EFFECTIVE_SET_FAMILY [detachable separate ANY]
			v_46: EFFECTIVE_SET [detachable separate ANY]
			v_47: REFERENCE_EQUALITY [SET [detachable separate ANY]]
			v_48: detachable ANY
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
			execute_safe (agent: REFERENCE_EQUALITY [detachable separate ANY]
				do
					create {REFERENCE_EQUALITY [detachable separate ANY]} Result
				end)
			check attached {REFERENCE_EQUALITY [detachable separate ANY]} last_object as l_ot4 then
				v_14 := l_ot4
			end
			execute_safe (agent v_8.is_universe)
			v_16 := last_object
			execute_safe (agent: EFFECTIVE_SET [detachable separate ANY]
				do
					create {EFFECTIVE_SET [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_SET [detachable separate ANY]} last_object as l_ot5 then
				v_21 := l_ot5
			end
			execute_safe (agent: REFERENCE_EQUALITY [detachable separate ANY]
				do
					create {REFERENCE_EQUALITY [detachable separate ANY]} Result
				end)
			check attached {REFERENCE_EQUALITY [detachable separate ANY]} last_object as l_ot6 then
				v_22 := l_ot6
			end
			execute_safe (agent: EFFECTIVE_SET [SET [SET [detachable separate ANY]]]
				do
					create {EFFECTIVE_SET [SET [SET [detachable separate ANY]]]} Result
				end)
			check attached {EFFECTIVE_SET [SET [SET [detachable separate ANY]]]} last_object as l_ot7 then
				v_26 := l_ot7
			end
			execute_safe (agent v_8.is_not_in (v_26))
			v_27 := last_object
			execute_safe (agent: EFFECTIVE_SET_FAMILY [detachable separate ANY]
				do
					create {EFFECTIVE_SET_FAMILY [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_SET_FAMILY [detachable separate ANY]} last_object as l_ot8 then
				v_30 := l_ot8
			end
			execute_safe (agent (a_arg1: REFERENCE_EQUALITY [detachable separate ANY]; a_arg2: REFERENCE_EQUALITY [detachable separate ANY]; a_arg3: EFFECTIVE_SET [detachable separate ANY]): EFFECTIVE_SET [detachable separate ANY]
				do
					create {EFFECTIVE_SET [detachable separate ANY]} Result.make_extended (a_arg1, a_arg2, a_arg3)
				end (v_14, v_22, v_21))
			check attached {EFFECTIVE_SET [detachable separate ANY]} last_object as l_ot9 then
				v_31 := l_ot9
			end
			execute_safe (agent v_30.prunned (v_31))
			v_32 := last_object
			execute_safe (agent v_8.given_set)
			v_33 := last_object
			execute_safe (agent v_8.universe_anchor)
			v_35 := last_object
			execute_safe (agent v_30.eq)
			v_36 := last_object
			execute_safe (agent: EFFECTIVE_SET_FAMILY [detachable separate ANY]
				do
					create {EFFECTIVE_SET_FAMILY [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_SET_FAMILY [detachable separate ANY]} last_object as l_ot10 then
				v_45 := l_ot10
			end
			execute_safe (agent (a_arg1: detachable NONE; a_arg2: REFERENCE_EQUALITY [detachable separate ANY]; a_arg3: EFFECTIVE_SET_FAMILY [detachable separate ANY]): EFFECTIVE_SET [detachable separate ANY]
				do
					create {EFFECTIVE_SET [detachable separate ANY]} Result.make_extended (a_arg1, a_arg2, a_arg3)
				end (Void, v_22, v_30))
			check attached {EFFECTIVE_SET [detachable separate ANY]} last_object as l_ot11 then
				v_46 := l_ot11
			end
			execute_safe (agent: REFERENCE_EQUALITY [SET [detachable separate ANY]]
				do
					create {REFERENCE_EQUALITY [SET [detachable separate ANY]]} Result
				end)
			check attached {REFERENCE_EQUALITY [SET [detachable separate ANY]]} last_object as l_ot12 then
				v_47 := l_ot12
			end

				-- Final routine call
			set_is_recovery_enabled (False)
			execute_safe (agent v_45.extended (v_46, v_47))
			v_48 := last_object
		end

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"
end

