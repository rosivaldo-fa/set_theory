note
	description: "Generated tests created by AutoTest."
	author: "Testing tool"

class
	NEW_TEST_SET_011

inherit
	EQA_GENERATED_TEST_SET

feature -- Test routines

	generated_test_1
		note
			testing: "type/generated"
			testing: "covers/{OBJECT_EQUALITY}.is_in"
		local
			v_4: OBJECT_EQUALITY [detachable separate ANY]
			v_5: detachable separate ANY
			v_6: detachable separate ANY
			v_7: detachable ANY
			v_8: EFFECTIVE_SET [ELEMENT]
			v_9: detachable ANY
		do
			execute_safe (agent: OBJECT_EQUALITY [detachable separate ANY]
				do
					create {OBJECT_EQUALITY [detachable separate ANY]} Result
				end)
			check attached {OBJECT_EQUALITY [detachable separate ANY]} last_object as l_ot1 then
				v_4 := l_ot1
			end
			execute_safe (agent: detachable separate ANY
				do
					create {detachable separate ANY} Result
				end)
			if attached {detachable separate ANY} last_object as l_ot2 then
				v_5 := l_ot2
			end
			execute_safe (agent: detachable separate ANY
				do
					create {detachable separate ANY} Result
				end)
			if attached {detachable separate ANY} last_object as l_ot3 then
				v_6 := l_ot3
			end
			execute_safe (agent v_4.holds_successively (v_5, v_5, v_6))
			v_7 := last_object
			execute_safe (agent: EFFECTIVE_SET [ELEMENT]
				do
					create {EFFECTIVE_SET [ELEMENT]} Result
				end)
			check attached {EFFECTIVE_SET [ELEMENT]} last_object as l_ot4 then
				v_8 := l_ot4
			end

				-- Final routine call
			set_is_recovery_enabled (False)
			execute_safe (agent v_4.is_in (v_8))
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

