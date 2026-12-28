import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1995-03-28 선고 94므1447 (사실상혼인관계존재확인)

원문: precedent-kr `가사/대법원/대법원_1995-03-28_94므1447.md` (sha256 `71e6a5c18c693755…`).
문장 대장: `docs/parent847/ledger/94므1447.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C94Meu1447

namespace I1

/-!
## 쟁점 94므1447-1 — 보정용

법원의 결론: 제소기간을 지켰거나 기간 제한이 없다
[s31] 원문: "이 사건 소가 적법하다고 본 원심의 조치에 확인청구의 대상과 당사자 적격에 관한 법리오해의 위법이 있다고 할 수 없다"

**미증명** (no_facts): 소를 낸 날(또는 그 상한)을 적은 구절이 없다. 사망일 1992. 5. 27.부터 1년 안에 냈는지 판결문에서 확인할 수 없다. 법원도 사망을 안 날부터 1년 안에 낼 수 있다는 법리를 말했을 뿐 기간 준수를 따로 판단하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "위 소외 망인과의 사이에 사실상혼인관계가 존재한다는 확인을 구하는 원고의 청구" -/
  f1 : w.suit = some .deFactoMarriage
  /-- [s10] 원문: "검사를 상대방으로 할 수 있다는 명문의 규정이 없어 피고에게 당사자 적격이 없으므로" -/
  f2 : w.defendant = some .prosecutor
  /-- [s13] 원문: "1992.5.27. 위 소외 망인의 사망시까지" -/
  f3 : w.eventOn = some 19920527

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : clockOf w = some .death ∧ StartNotBefore w 19920527 := by
  exact ⟨by simp [clockOf, hf.f1, hf.f2], Or.inr (Or.inl hf.f3)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .deFactoMarriage
    defendant := some .prosecutor
    eventOn := some 19920527 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C94Meu1447
