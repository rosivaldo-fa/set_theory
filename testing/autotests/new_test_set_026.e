note
	description: "Generated tests created by AutoTest."
	author: "Testing tool"

class
	NEW_TEST_SET_026

inherit
	EQA_GENERATED_TEST_SET

feature -- Test routines

	generated_test_1
		note
			testing: "type/generated"
			testing: "covers/{EFFECTIVE_UNIVERSE}.is_in"
		local
			v_13: EFFECTIVE_UNIVERSE [detachable separate ANY]
			v_19: detachable ANY
			v_21: detachable ANY
			v_27: EFFECTIVE_SET [SET [detachable separate ANY]]
			v_28: detachable ANY
		do
			execute_safe (agent: EFFECTIVE_UNIVERSE [detachable separate ANY]
				do
					create {EFFECTIVE_UNIVERSE [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_UNIVERSE [detachable separate ANY]} last_object as l_ot1 then
				v_13 := l_ot1
			end
			execute_safe (agent v_13.is_universe)
			v_19 := last_object
			execute_safe (agent v_13.out)
			v_21 := last_object
			execute_safe (agent: EFFECTIVE_SET [SET [detachable separate ANY]]
				do
					create {EFFECTIVE_SET [SET [detachable separate ANY]]} Result
				end)
			check attached {EFFECTIVE_SET [SET [detachable separate ANY]]} last_object as l_ot2 then
				v_27 := l_ot2
			end

				-- Final routine call
			set_is_recovery_enabled (False)
			execute_safe (agent v_13.is_in (v_27))
			v_28 := last_object
		end

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"
end

