note
	description: "Generated tests created by AutoTest."
	author: "Testing tool"

class
	NEW_TEST_SET_006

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
			v_3: REFERENCE_EQUALITY [detachable separate ANY]
			v_4: detachable separate ANY
			v_5: detachable ANY
			v_8: EFFECTIVE_SET [ELEMENT]
			v_9: detachable ANY
		do
			v_1 := Void
			execute_safe (agent: REFERENCE_EQUALITY [detachable separate ANY]
				do
					create {REFERENCE_EQUALITY [detachable separate ANY]} Result
				end)
			check attached {REFERENCE_EQUALITY [detachable separate ANY]} last_object as l_ot1 then
				v_2 := l_ot1
			end
			execute_safe (agent: REFERENCE_EQUALITY [detachable separate ANY]
				do
					create {REFERENCE_EQUALITY [detachable separate ANY]} Result
				end)
			check attached {REFERENCE_EQUALITY [detachable separate ANY]} last_object as l_ot2 then
				v_3 := l_ot2
			end
			execute_safe (agent: detachable separate ANY
				do
					create {detachable separate ANY} Result
				end)
			if attached {detachable separate ANY} last_object as l_ot3 then
				v_4 := l_ot3
			end
			execute_safe (agent v_3.holds_successively (v_2, v_4, Void))
			v_5 := last_object
			execute_safe (agent: EFFECTIVE_SET [ELEMENT]
				do
					create {EFFECTIVE_SET [ELEMENT]} Result
				end)
			check attached {EFFECTIVE_SET [ELEMENT]} last_object as l_ot4 then
				v_8 := l_ot4
			end

				-- Final routine call
			set_is_recovery_enabled (False)
			execute_safe (agent v_3.is_in (v_8))
			v_9 := last_object
		end

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"
end

