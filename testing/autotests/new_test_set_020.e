note
	description: "Generated tests created by AutoTest."
	author: "Testing tool"

class
	NEW_TEST_SET_020

inherit
	EQA_GENERATED_TEST_SET

feature -- Test routines

	generated_test_1
		note
			testing: "type/generated"
			testing: "covers/{EFFECTIVE_COMPLEMENT_SET}.is_in"
		local
			v_3: REFERENCE_EQUALITY [detachable separate ANY]
			v_4: EFFECTIVE_SET [detachable separate ANY]
			v_5: EFFECTIVE_COMPLEMENT_SET [detachable separate ANY]
			v_6: EFFECTIVE_COMPLEMENT_SET [detachable separate ANY]
			v_7: EFFECTIVE_SET [SET [detachable separate ANY]]
			v_8: detachable ANY
			v_9: detachable ANY
			v_10: detachable ANY
			v_11: detachable ANY
			v_12: detachable ANY
			v_13: EFFECTIVE_COMPLEMENT_SET [detachable separate ANY]
			v_14: EFFECTIVE_SET [detachable separate ANY]
			v_16: EFFECTIVE_COMPLEMENT_SET [detachable separate ANY]
			v_18: detachable ANY
			v_19: EFFECTIVE_UNIVERSE [detachable separate ANY]
			v_62: EFFECTIVE_COMPLEMENT_SET [detachable separate ANY]
			v_66: EFFECTIVE_SET [SET [detachable separate ANY]]
			v_67: detachable ANY
		do
			execute_safe (agent: REFERENCE_EQUALITY [detachable separate ANY]
				do
					create {REFERENCE_EQUALITY [detachable separate ANY]} Result
				end)
			check attached {REFERENCE_EQUALITY [detachable separate ANY]} last_object as l_ot1 then
				v_3 := l_ot1
			end
			execute_safe (agent: EFFECTIVE_SET [detachable separate ANY]
				do
					create {EFFECTIVE_SET [detachable separate ANY]} Result
				end)
			check attached {EFFECTIVE_SET [detachable separate ANY]} last_object as l_ot2 then
				v_4 := l_ot2
			end
			execute_safe (agent (a_arg1: EFFECTIVE_SET [detachable separate ANY]): EFFECTIVE_COMPLEMENT_SET [detachable separate ANY]
				do
					create {EFFECTIVE_COMPLEMENT_SET [detachable separate ANY]} Result.make (a_arg1)
				end (v_4))
			check attached {EFFECTIVE_COMPLEMENT_SET [detachable separate ANY]} last_object as l_ot3 then
				v_5 := l_ot3
			end
			execute_safe (agent v_5.subset_anchor)
			check attached {EFFECTIVE_COMPLEMENT_SET [detachable separate ANY]} last_object as l_ot4 then
				v_6 := l_ot4
			end
			execute_safe (agent: EFFECTIVE_SET [SET [detachable separate ANY]]
				do
					create {EFFECTIVE_SET [SET [detachable separate ANY]]} Result
				end)
			check attached {EFFECTIVE_SET [SET [detachable separate ANY]]} last_object as l_ot5 then
				v_7 := l_ot5
			end
			execute_safe (agent v_5.is_not_in (v_7))
			v_8 := last_object
			execute_safe (agent v_5.universe)
			v_9 := last_object
			execute_safe (agent v_6.has (v_3))
			v_10 := last_object
			execute_safe (agent v_6.prunned (v_6))
			v_11 := last_object
			execute_safe (agent v_6.does_not_have (v_5))
			v_12 := last_object
			execute_safe (agent (a_arg1: EFFECTIVE_COMPLEMENT_SET [detachable separate ANY]): EFFECTIVE_COMPLEMENT_SET [detachable separate ANY]
				do
					create {EFFECTIVE_COMPLEMENT_SET [detachable separate ANY]} Result.make (a_arg1)
				end (v_6))
			check attached {EFFECTIVE_COMPLEMENT_SET [detachable separate ANY]} last_object as l_ot6 then
				v_13 := l_ot6
			end
			execute_safe (agent v_13.superset_anchor)
			check attached {EFFECTIVE_SET [detachable separate ANY]} last_object as l_ot7 then
				v_14 := l_ot7
			end
			execute_safe (agent (a_arg1: EFFECTIVE_SET [detachable separate ANY]): EFFECTIVE_COMPLEMENT_SET [detachable separate ANY]
				do
					create {EFFECTIVE_COMPLEMENT_SET [detachable separate ANY]} Result.make (a_arg1)
				end (v_14))
			check attached {EFFECTIVE_COMPLEMENT_SET [detachable separate ANY]} last_object as l_ot8 then
				v_16 := l_ot8
			end
			execute_safe (agent v_16.extended (v_3, v_3))
			v_18 := last_object
			execute_safe (agent v_16.u)
			check attached {EFFECTIVE_UNIVERSE [detachable separate ANY]} last_object as l_ot9 then
				v_19 := l_ot9
			end
			execute_safe (agent (a_arg1: EFFECTIVE_UNIVERSE [detachable separate ANY]): EFFECTIVE_COMPLEMENT_SET [detachable separate ANY]
				do
					create {EFFECTIVE_COMPLEMENT_SET [detachable separate ANY]} Result.make (a_arg1)
				end (v_19))
			check attached {EFFECTIVE_COMPLEMENT_SET [detachable separate ANY]} last_object as l_ot10 then
				v_62 := l_ot10
			end
			execute_safe (agent: EFFECTIVE_SET [SET [detachable separate ANY]]
				do
					create {EFFECTIVE_SET [SET [detachable separate ANY]]} Result
				end)
			check attached {EFFECTIVE_SET [SET [detachable separate ANY]]} last_object as l_ot11 then
				v_66 := l_ot11
			end

				-- Final routine call
			set_is_recovery_enabled (False)
			execute_safe (agent v_62.is_in (v_66))
			v_67 := last_object
		end

note
	copyright: "Copyright (c) 2012-2026, Rosivaldo F Alves"
	license: "[
		Eiffel Forum License v2
		(see https://www.eiffel.com/licensing/forum.txt)
		]"
	source: "https://github.com/rosivaldo-fa/set_theory"
end

