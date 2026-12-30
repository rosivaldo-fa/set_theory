note
	description: "Generated tests created by AutoTest."
	author: "Testing tool"

class
	NEW_TEST_SET_027
	
inherit
	EQA_GENERATED_TEST_SET

feature -- Test routines

	generated_test_1
		note
			testing: "type/generated"
			testing: "covers/{EFFECTIVE_UNIVERSE}.extended"
		local
			v_11: EFFECTIVE_UNIVERSE [detachable separate ANY]
			v_12: detachable ANY
			v_18: detachable ANY
			v_22: EFFECTIVE_UNIVERSE [detachable separate ANY]
			v_23: detachable ANY
			v_38: REFERENCE_EQUALITY [detachable separate ANY]
			v_39: detachable ANY
		do
			execute_safe (agent: EFFECTIVE_UNIVERSE [detachable separate ANY]
				do
					create {EFFECTIVE_UNIVERSE [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_UNIVERSE [detachable separate ANY]} last_object as l_ot1 then
				v_11 := l_ot1
			end
			execute_safe (agent v_11.debug_output)
			v_12 := last_object
			execute_safe (agent v_11.is_universe)
			v_18 := last_object
			execute_safe (agent: EFFECTIVE_UNIVERSE [detachable separate ANY]
				do
					create {EFFECTIVE_UNIVERSE [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_UNIVERSE [detachable separate ANY]} last_object as l_ot2 then
				v_22 := l_ot2
			end
			execute_safe (agent v_22.debug_output)
			v_23 := last_object
			execute_safe (agent: REFERENCE_EQUALITY [detachable separate ANY]
				do
					create {REFERENCE_EQUALITY [detachable separate ANY]} Result
				end)
			check attached {REFERENCE_EQUALITY [detachable separate ANY]} last_object as l_ot3 then
				v_38 := l_ot3
			end

				-- Final routine call
			set_is_recovery_enabled (False)
			execute_safe (agent v_11.extended (v_22, v_38))
			v_39 := last_object
		end

end

