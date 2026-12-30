note
	description: "Generated tests created by AutoTest."
	author: "Testing tool"

class
	NEW_TEST_SET_029

inherit
	EQA_GENERATED_TEST_SET

feature -- Test routines

	generated_test_1
		note
			testing: "type/generated"
			testing: "covers/{EFFECTIVE_UNIVERSE}.element_is_not_in"
		local
			v_13: EFFECTIVE_UNIVERSE [detachable separate ANY]
			v_14: EFFECTIVE_UNIVERSE [detachable separate ANY]
			v_19: BOOLEAN
			v_24: EFFECTIVE_UNIVERSE [detachable separate ANY]
			v_25: detachable ANY
			v_34: EFFECTIVE_UNIVERSE [detachable separate ANY]
			v_35: EFFECTIVE_UNIVERSE [ELEMENT]
			v_40: detachable ANY
			v_58: detachable ANY
			v_61: REFERENCE_EQUALITY [ELEMENT]
			v_69: detachable ANY
			v_73: EFFECTIVE_SET [ELEMENT]
			v_74: detachable ANY
		do
			execute_safe (agent: EFFECTIVE_UNIVERSE [detachable separate ANY]
				do
					create {EFFECTIVE_UNIVERSE [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_UNIVERSE [detachable separate ANY]} last_object as l_ot1 then
				v_13 := l_ot1
			end
			execute_safe (agent: EFFECTIVE_UNIVERSE [detachable separate ANY]
				do
					create {EFFECTIVE_UNIVERSE [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_UNIVERSE [detachable separate ANY]} last_object as l_ot2 then
				v_14 := l_ot2
			end
			execute_safe (agent v_13.is_universe)
			check attached {BOOLEAN} last_boolean as l_ot3 then
				v_19 := l_ot3
			end
			execute_safe (agent: EFFECTIVE_UNIVERSE [detachable separate ANY]
				do
					create {EFFECTIVE_UNIVERSE [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_UNIVERSE [detachable separate ANY]} last_object as l_ot4 then
				v_24 := l_ot4
			end
			execute_safe (agent v_24.prunned (v_19))
			v_25 := last_object
			execute_safe (agent: EFFECTIVE_UNIVERSE [detachable separate ANY]
				do
					create {EFFECTIVE_UNIVERSE [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_UNIVERSE [detachable separate ANY]} last_object as l_ot5 then
				v_34 := l_ot5
			end
			execute_safe (agent: EFFECTIVE_UNIVERSE [ELEMENT]
				do
					create {EFFECTIVE_UNIVERSE [ELEMENT]} Result
				end)
			check attached {EFFECTIVE_UNIVERSE [ELEMENT]} last_object as l_ot6 then
				v_35 := l_ot6
			end
			execute_safe (agent v_35.has (v_24))
			v_40 := last_object
			execute_safe (agent v_34.is_universe)
			v_58 := last_object
			execute_safe (agent: REFERENCE_EQUALITY [ELEMENT]
				do
					create {REFERENCE_EQUALITY [ELEMENT]} Result
				end)
			check attached {REFERENCE_EQUALITY [ELEMENT]} last_object as l_ot7 then
				v_61 := l_ot7
			end
			execute_safe (agent v_34.universe)
			v_69 := last_object
			execute_safe (agent (a_arg1: EFFECTIVE_UNIVERSE [detachable separate ANY]; a_arg2: REFERENCE_EQUALITY [ELEMENT]; a_arg3: EFFECTIVE_UNIVERSE [ELEMENT]): EFFECTIVE_SET [ELEMENT]
				do
					create {EFFECTIVE_SET [ELEMENT]} Result.make_extended (a_arg1, a_arg2, a_arg3)
				end (v_34, v_61, v_35))
			check attached {EFFECTIVE_SET [ELEMENT]} last_object as l_ot8 then
				v_73 := l_ot8
			end

				-- Final routine call
			set_is_recovery_enabled (False)
			execute_safe (agent v_14.element_is_not_in (v_73))
			v_74 := last_object
		end

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"
end

