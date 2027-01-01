import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2018-09-13 선고 2018두38345 (취득세경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-09-13_2018두38345.md` (sha256 `1154879a4770e634…`).
문장 대장: `docs/acq7/ledger/2018두38345.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2018Du38345

namespace I1

/-!
## 쟁점 2018두38345-1 — 검증용(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s14] 원문: "원심의 이러한 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: post_rescission
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "소외인으로부터 매수한" -/
  f1 : w.cause = .sale
  /-- [s11] 원문: "2013. 2. 25. 소유권이전등기를 마치고" -/
  f2 : w.registeredOwn
  /-- [s11] 원문: "매도인 소외인이 원고의 잔금 지체를 이유로 매매계약 해제를 원인으로 한" -/
  f3 : w.postEvent = some .conditionOrRight
  /-- [s11] 원문: "2013. 2. 25. 소유권이전등기를 마치고 그에 대한 취득세 등을 신고·납부한 사실, 매도인 소외인이 원고의 잔금 지체를 이유로 매매계약 해제를 원인으로 한 이 사건 부동산에 관한 소유권이전등기 청구의 소" -/
  f4 : w.postAfter = some true

theorem holding (w : World) (hf : Findings w) : Acquired w ∧ ClaimStands w := by
  refine ⟨?_, hf.f4, ?_⟩
  · simp only [Acquired, hf.f1]
    exact Or.inl ⟨hf.f2, by rw [hf.f1]; intro h; cases h⟩
  · simp only [hf.f3]
    exact Or.inr (Or.inl hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := .sale
    registeredOwn := True
    postEvent := some .conditionOrRight
    postAfter := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2018Du38345
