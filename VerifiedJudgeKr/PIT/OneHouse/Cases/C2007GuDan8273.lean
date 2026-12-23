import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울행정법원 2007-12-05 선고 2007구단8273 (양도소득세부과처분취소)

원문: precedent-kr `세무/하급심/서울행정법원_2007-12-05_2007구단8273.md` (sha256 `172fff561b0ba897…`).
문장 대장: `docs/pit_onehouse/ledger/2007구단8273.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2007GuDan8273

namespace I1

/-!
## 쟁점 2007구단8273-1 — 옛 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s32] 원문: "원고가 이 사건 아파트의 양도로 인하여 얻은 양도소득은 소득세법 제89조 제2호에 규정된 1세대 1주택 보유자의 주택양도로 인한 소득에 해당한다고 할 것이고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s9] 원문: "원고는 2001. 8. 13. 취득한 서울 송파구 ○○동(지번 1 및 아파트 동호수 생략)를 2006. 3. 20. 양도하고" -/
  f3 : w.transfer = some 20060320
  /-- [s9] 원문: "원고는 2001. 8. 13. 취득한 서울 송파구 ○○동(지번 1 및 아파트 동호수 생략)를" -/
  f4 : w.acquired = some 20010813
  /-- [s9] 원문: "서울 송파구 ○○동(지번 1 및 아파트 동호수 생략)를 2006. 3. 20. 양도하고" -/
  f5 : w.subject = .house
  /-- [s22] 원문: "원고는 이 사건 아파트의 양도시기 이전부터 이 사건 재건축 아파트를 소유하고 있었는데" -/
  f6 : w.others = [{ kind := .building }]
  /-- [s9] 원문: "서울 송파구 ○○동(지번 1 및 아파트 동호수 생략)" -/
  f7 : w.inResArea = true
  /-- [s9] 원문: "서울 송파구 ○○동(지번 1 및 아파트 동호수 생략)" -/
  f8 : w.apartment = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "더 이상 주거 용도로 사용하는 것이 불가능한 상태에 있다고 보여지므로" -/
  a1 : ¬ w.dwelling { kind := .building }

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Single w := by
  apply single_of_alone
  intro o ho hc
  simp [hf.f6] at ho
  subst ho
  exact ha.a1 hc.2.1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 20060320
    acquired := some 20010813
    inResArea := true
    apartment := true
    others := [{ kind := .building }]
    dwelling := fun _ => False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2007GuDan8273
