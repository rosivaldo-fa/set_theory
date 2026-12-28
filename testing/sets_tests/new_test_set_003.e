note
	description: "Generated tests created by AutoTest."
	author: "Testing tool"

class
	NEW_TEST_SET_003

inherit
	EQA_GENERATED_TEST_SET

feature -- Test routines

	generated_test_1
		note
			testing: "type/generated"
			testing: "covers/{EFFECTIVE_SET}.element_is_in"
		local
			v_5: EFFECTIVE_SET [ELEMENT]
			v_7: EFFECTIVE_SET [ELEMENT]
			v_10: REFERENCE_EQUALITY [ELEMENT]
			v_11: EFFECTIVE_SET [ELEMENT]
			v_12: detachable ANY
		do
			execute_safe (agent: EFFECTIVE_SET [ELEMENT]
				do
					create {EFFECTIVE_SET [ELEMENT]} Result
				end)
			check attached {EFFECTIVE_SET [ELEMENT]} last_object as l_ot1 then
				v_5 := l_ot1
			end
			execute_safe (agent: EFFECTIVE_SET [ELEMENT]
				do
					create {EFFECTIVE_SET [ELEMENT]} Result
				end)
			check attached {EFFECTIVE_SET [ELEMENT]} last_object as l_ot2 then
				v_7 := l_ot2
			end
			execute_safe (agent: REFERENCE_EQUALITY [ELEMENT]
				do
					create {REFERENCE_EQUALITY [ELEMENT]} Result
				end)
			check attached {REFERENCE_EQUALITY [ELEMENT]} last_object as l_ot3 then
				v_10 := l_ot3
			end
			execute_safe (agent (a_arg1: EFFECTIVE_SET [ELEMENT]; a_arg2: REFERENCE_EQUALITY [ELEMENT]; a_arg3: EFFECTIVE_SET [ELEMENT]): EFFECTIVE_SET [ELEMENT]
				do
					create {EFFECTIVE_SET [ELEMENT]} Result.make_extended (a_arg1, a_arg2, a_arg3)
				end (v_7, v_10, v_5))
			check attached {EFFECTIVE_SET [ELEMENT]} last_object as l_ot4 then
				v_11 := l_ot4
			end

				-- Final routine call
			set_is_recovery_enabled (False)
			execute_safe (agent v_7.element_is_in (v_11))
			v_12 := last_object
		end

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"
end

