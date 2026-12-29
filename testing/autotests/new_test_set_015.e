note
	description: "Generated tests created by AutoTest."
	author: "Testing tool"

class
	NEW_TEST_SET_015

inherit
	EQA_GENERATED_TEST_SET

feature -- Test routines

	generated_test_1
		note
			testing: "type/generated"
			testing: "covers/{EFFECTIVE_SET}.is_not_in"
		local
			v_7: detachable separate ANY
			v_10: EFFECTIVE_SET [detachable separate ANY]
			v_13: EFFECTIVE_SET [detachable separate ANY]
			v_14: detachable ANY
			v_15: detachable ANY
			v_18: detachable ANY
			v_29: EFFECTIVE_SET [SET [detachable separate ANY]]
			v_30: detachable ANY
		do
			execute_safe (agent: detachable separate ANY
				do
					create {detachable separate ANY} Result
				end)
			if attached {detachable separate ANY} last_object as l_ot1 then
				v_7 := l_ot1
			end
			execute_safe (agent: EFFECTIVE_SET [detachable separate ANY]
				do
					create {EFFECTIVE_SET [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_SET [detachable separate ANY]} last_object as l_ot2 then
				v_10 := l_ot2
			end
			execute_safe (agent: EFFECTIVE_SET [detachable separate ANY]
				do
					create {EFFECTIVE_SET [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_SET [detachable separate ANY]} last_object as l_ot3 then
				v_13 := l_ot3
			end
			execute_safe (agent v_13.given_element)
			v_14 := last_object
			execute_safe (agent v_10.prunned (v_7))
			v_15 := last_object
			execute_safe (agent v_10.does_not_have (v_13))
			v_18 := last_object
			execute_safe (agent: EFFECTIVE_SET [SET [detachable separate ANY]]
				do
					create {EFFECTIVE_SET [SET [detachable separate ANY]]} Result
				end)
			check attached {EFFECTIVE_SET [SET [detachable separate ANY]]} last_object as l_ot4 then
				v_29 := l_ot4
			end

				-- Final routine call
			set_is_recovery_enabled (False)
			execute_safe (agent v_10.is_not_in (v_29))
			v_30 := last_object
		end

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"
end

