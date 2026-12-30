note
	description: "Generated tests created by AutoTest."
	author: "Testing tool"

class
	NEW_TEST_SET_030

inherit
	EQA_GENERATED_TEST_SET

feature -- Test routines

	generated_test_1
		note
			testing: "type/generated"
			testing: "covers/{EFFECTIVE_UNIVERSE}.element_is_in"
		local
			v_154: EFFECTIVE_UNIVERSE [detachable separate ANY]
			v_155: EFFECTIVE_SET [ELEMENT]
			v_156: detachable ANY
		do
			execute_safe (agent: EFFECTIVE_UNIVERSE [detachable separate ANY]
				do
					create {EFFECTIVE_UNIVERSE [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_UNIVERSE [detachable separate ANY]} last_object as l_ot1 then
				v_154 := l_ot1
			end
			execute_safe (agent: EFFECTIVE_SET [ELEMENT]
				do
					create {EFFECTIVE_SET [ELEMENT]} Result
				end)
			check attached {EFFECTIVE_SET [ELEMENT]} last_object as l_ot2 then
				v_155 := l_ot2
			end

				-- Final routine call
			set_is_recovery_enabled (False)
			execute_safe (agent v_154.element_is_in (v_155))
			v_156 := last_object
		end

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"
end

