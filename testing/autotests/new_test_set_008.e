note
	description: "Generated tests created by AutoTest."
	author: "Testing tool"

class
	NEW_TEST_SET_008

inherit
	EQA_GENERATED_TEST_SET

feature -- Test routines

	generated_test_1
		note
			testing: "type/generated"
			testing: "covers/{REFERENCE_EQUALITY}.is_in"
		local
			v_1: detachable ANY
			v_2: REFERENCE_EQUALITY [detachable separate ANY]
			v_3: detachable ANY
			v_4: EFFECTIVE_SET [ELEMENT]
			v_5: detachable ANY
			v_6: detachable ANY
			v_7: EFFECTIVE_SET [ELEMENT]
			v_8: detachable ANY
		do
			v_1 := Void
			execute_safe (agent: REFERENCE_EQUALITY [detachable separate ANY]
				do
					create {REFERENCE_EQUALITY [detachable separate ANY]} Result
				end)
			check attached {REFERENCE_EQUALITY [detachable separate ANY]} last_object as l_ot1 then
				v_2 := l_ot1
			end
			execute_safe (agent v_2.holds (Void, v_2))
			v_3 := last_object
			execute_safe (agent: EFFECTIVE_SET [ELEMENT]
				do
					create {EFFECTIVE_SET [ELEMENT]} Result
				end)
			check attached {EFFECTIVE_SET [ELEMENT]} last_object as l_ot2 then
				v_4 := l_ot2
			end
			execute_safe (agent v_2.is_not_in (v_4))
			v_5 := last_object
			execute_safe (agent v_2.holds_successively (v_2, Void, v_4))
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
			execute_safe (agent v_2.is_in (v_7))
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

