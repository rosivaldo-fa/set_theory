note
	description: "Generated tests created by AutoTest."
	author: "Testing tool"

class
	NEW_TEST_SET_002

inherit
	EQA_GENERATED_TEST_SET

feature -- Test routines

	generated_test_1
		note
			testing: "type/generated"
			testing: "covers/{ELEMENT}.is_not_in"
		local
			v_4: ELEMENT
			v_5: EFFECTIVE_SET [ELEMENT]
			v_6: detachable ANY
			v_7: EFFECTIVE_SET [ELEMENT]
			v_8: detachable ANY
		do
			execute_safe (agent: ELEMENT
					do
						create {ELEMENT} Result
					end)
			check attached {ELEMENT} last_object as l_ot1 then
				v_4 := l_ot1
			end
			execute_safe (agent: EFFECTIVE_SET [ELEMENT]
					do
						create {EFFECTIVE_SET [ELEMENT]} Result
					end)
			check attached {EFFECTIVE_SET [ELEMENT]} last_object as l_ot2 then
				v_5 := l_ot2
			end
			execute_safe (agent v_4.is_in (v_5))
			v_6 := last_object
			execute_safe (agent: EFFECTIVE_SET [ELEMENT]
					do
						create {EFFECTIVE_SET [ELEMENT]} Result
					end)
			check attached {EFFECTIVE_SET [ELEMENT]} last_object as l_ot3 then
				v_7 := l_ot3
			end

				-- Final routine call
			set_is_recovery_enabled (False)
			execute_safe (agent v_4.is_not_in (v_7))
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

