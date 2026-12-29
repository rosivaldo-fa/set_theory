note
	description: "Generated tests created by AutoTest."
	author: "Testing tool"

class
	NEW_TEST_SET_021

inherit
	EQA_GENERATED_TEST_SET

feature -- Test routines

	generated_test_1
		note
			testing: "type/generated"
			testing: "covers/{EFFECTIVE_SET_FAMILY}.element_is_in"
		local
			v_2: EFFECTIVE_SET_FAMILY [detachable separate ANY]
			v_3: detachable ANY
			v_4: EFFECTIVE_SET [ELEMENT]
			v_5: detachable ANY
		do
			execute_safe (agent: EFFECTIVE_SET_FAMILY [detachable separate ANY]
				do
					create {EFFECTIVE_SET_FAMILY [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_SET_FAMILY [detachable separate ANY]} last_object as l_ot1 then
				v_2 := l_ot1
			end
			execute_safe (agent v_2.out)
			v_3 := last_object
			execute_safe (agent: EFFECTIVE_SET [ELEMENT]
				do
					create {EFFECTIVE_SET [ELEMENT]} Result
				end)
			check attached {EFFECTIVE_SET [ELEMENT]} last_object as l_ot2 then
				v_4 := l_ot2
			end

				-- Final routine call
			set_is_recovery_enabled (False)
			execute_safe (agent v_2.element_is_in (v_4))
			v_5 := last_object
		end

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"
end

