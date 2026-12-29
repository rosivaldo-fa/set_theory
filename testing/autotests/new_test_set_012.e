note
	description: "Generated tests created by AutoTest."
	author: "Testing tool"

class
	NEW_TEST_SET_012

inherit
	EQA_GENERATED_TEST_SET

feature -- Test routines

	generated_test_1
		note
			testing: "type/generated"
			testing: "covers/{OBJECT_EQUALITY}.is_not_in"
		local
			v_1: detachable ANY
			v_2: OBJECT_EQUALITY [detachable separate ANY]
			v_3: detachable ANY
			v_4: OBJECT_EQUALITY [ELEMENT]
			v_5: ELEMENT
			v_6: ELEMENT
			v_7: detachable ANY
			v_8: EFFECTIVE_SET [ELEMENT]
			v_9: detachable ANY
			v_10: EFFECTIVE_SET [ELEMENT]
			v_11: detachable ANY
		do
			v_1 := Void
			execute_safe (agent: OBJECT_EQUALITY [detachable separate ANY]
				do
					create {OBJECT_EQUALITY [detachable separate ANY]} Result
				end)
			check attached {OBJECT_EQUALITY [detachable separate ANY]} last_object as l_ot1 then
				v_2 := l_ot1
			end
			execute_safe (agent v_2.holds (Void, Void))
			v_3 := last_object
			execute_safe (agent: OBJECT_EQUALITY [ELEMENT]
				do
					create {OBJECT_EQUALITY [ELEMENT]} Result
				end)
			check attached {OBJECT_EQUALITY [ELEMENT]} last_object as l_ot2 then
				v_4 := l_ot2
			end
			execute_safe (agent: ELEMENT
				do
					create {ELEMENT} Result
				end)
			check attached {ELEMENT} last_object as l_ot3 then
				v_5 := l_ot3
			end
			execute_safe (agent: ELEMENT
				do
					create {ELEMENT} Result
				end)
			check attached {ELEMENT} last_object as l_ot4 then
				v_6 := l_ot4
			end
			execute_safe (agent v_4.holds_successively (v_5, v_5, v_6))
			v_7 := last_object
			execute_safe (agent: EFFECTIVE_SET [ELEMENT]
				do
					create {EFFECTIVE_SET [ELEMENT]} Result
				end)
			check attached {EFFECTIVE_SET [ELEMENT]} last_object as l_ot5 then
				v_8 := l_ot5
			end
			execute_safe (agent v_4.is_in (v_8))
			v_9 := last_object
			execute_safe (agent (a_arg1: ELEMENT; a_arg2: OBJECT_EQUALITY [ELEMENT]; a_arg3: EFFECTIVE_SET [ELEMENT]): EFFECTIVE_SET [ELEMENT]
				do
					create {EFFECTIVE_SET [ELEMENT]} Result.make_extended (a_arg1, a_arg2, a_arg3)
				end (create {ELEMENT}, v_4, v_8))
			check attached {EFFECTIVE_SET [ELEMENT]} last_object as l_ot6 then
				v_10 := l_ot6
			end

				-- Final routine call
			set_is_recovery_enabled (False)
			execute_safe (agent v_2.is_not_in (v_10))
			v_11 := last_object
		end

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"
end

