note
	description: "Generated tests created by AutoTest."
	author: "Testing tool"

class
	NEW_TEST_SET_016

inherit
	EQA_GENERATED_TEST_SET

feature -- Test routines

	generated_test_1
		note
			testing: "type/generated"
			testing: "covers/{EFFECTIVE_COMPLEMENT_SET}.is_not_in"
		local
			v_4: EFFECTIVE_SET [detachable separate ANY]
			v_5: EFFECTIVE_COMPLEMENT_SET [detachable separate ANY]
			v_6: detachable ANY
			v_7: EFFECTIVE_SET [SET [detachable separate ANY]]
			v_8: detachable ANY
		do
			execute_safe (agent: EFFECTIVE_SET [detachable separate ANY]
				do
					create {EFFECTIVE_SET [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_SET [detachable separate ANY]} last_object as l_ot1 then
				v_4 := l_ot1
			end
			execute_safe (agent (a_arg1: EFFECTIVE_SET [detachable separate ANY]): EFFECTIVE_COMPLEMENT_SET [detachable separate ANY]
				do
					create {EFFECTIVE_COMPLEMENT_SET [detachable separate ANY]} Result.make (a_arg1)
				end (v_4))
			check attached {EFFECTIVE_COMPLEMENT_SET [detachable separate ANY]} last_object as l_ot2 then
				v_5 := l_ot2
			end
			execute_safe (agent v_5.subset_anchor)
			v_6 := last_object
			execute_safe (agent: EFFECTIVE_SET [SET [detachable separate ANY]]
				do
					create {EFFECTIVE_SET [SET [detachable separate ANY]]} Result
				end)
			check attached {EFFECTIVE_SET [SET [detachable separate ANY]]} last_object as l_ot3 then
				v_7 := l_ot3
			end

				-- Final routine call
			set_is_recovery_enabled (False)
			execute_safe (agent v_5.is_not_in (v_7))
			v_8 := last_object
		end

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"
end

