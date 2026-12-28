import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2009-02-26 선고 2005다32418 (구상금)

원문: precedent-kr `민사/대법원/대법원_2009-02-26_2005다32418.md` (sha256 `90f156ce715c8030…`).
문장 대장: `docs/rehab152/ledger/2005다32418.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2005Da32418

namespace I1

/-!
## 쟁점 2005다32418-1 — 보정용

법원의 결론: 공익채권이다
[s12] 원문: "이 사건 교통세가 구 회사정리법 제208조 제9호의 공익채권에 해당한다고 본 원심 판단은 정당하고"

**미증명** (no_facts): 정리절차개시 당시 (연장된) 납부기한이 지나지 않았다는 인정사실이 없다. 판결문은 연장승인의 효력과 제208조 제9호의 법리만 말하고 이 사건의 개시일, 납부기한, 연장된 기한을 적지 않았다. 연장된 기한이 개시 당시 지나지 않았으면 공익채권이 된다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "구 회사정리법 제208조 제9호" -/
  f1 : w.act = .cra
  /-- [s12] 원문: "이 사건 교통세" -/
  f2 : w.taxItem = some .transport
  /-- [s16] 원문: "서인천세무서장이 가지고 있던 이 사건 교통세" -/
  f3 : w.tax = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.duePassed = some false → w.dueOn = none → TaxCommon w := by
  intro hp hd
  refine ⟨?_, ?_⟩
  · simp only [ListedTax, hf.f2]
    exact Or.inl hf.f1
  · simp only [NotDue, hd, hp]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .cra
    tax := true
    taxItem := some .transport }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2005Da32418
