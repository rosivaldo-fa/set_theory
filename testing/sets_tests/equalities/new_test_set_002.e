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
			testing: "covers/{OBJECT_STANDARD_EQUALITY}.is_not_in"
		local
			v_8: OBJECT_STANDARD_EQUALITY [detachable separate ANY]
			v_10: EFFECTIVE_SET [detachable separate ANY]
			v_11: detachable ANY
		do
			execute_safe (agent: OBJECT_STANDARD_EQUALITY [detachable separate ANY]
				do
					create {OBJECT_STANDARD_EQUALITY [detachable separate ANY]} Result
				end)
			check attached {OBJECT_STANDARD_EQUALITY [detachable separate ANY]} last_object as l_ot1 then
				v_8 := l_ot1
			end
			execute_safe (agent: EFFECTIVE_SET [detachable separate ANY]
				do
					create {EFFECTIVE_SET [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_SET [detachable separate ANY]} last_object as l_ot2 then
				v_10 := l_ot2
			end

				-- Final routine call
			set_is_recovery_enabled (False)
			execute_safe (agent v_8.is_not_in (v_10))
			v_11 := last_object
		end

end

