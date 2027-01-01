import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2018-09-13 선고 2015두57345 (취득세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-09-13_2015두57345.md` (sha256 `a187f05cddfd790c…`).
문장 대장: `docs/acq7/ledger/2015두57345.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2015Du57345

namespace I1

/-!
## 쟁점 2015두57345-1 — 검증용(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s15] 원문: "이 사건 처분이 적법하다고 본 원심의 결론은 정당하고"

이 판결이 스스로 세운 법리로 증명함: post_price_cut
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고들이 이 사건 아파트를 각 분양받은 후" -/
  f1 : w.subject = .property
  /-- [s11] 원문: "아파트에 관한 각 소유권이전등기를 마친 사실" -/
  f2 : w.registeredOwn
  /-- [s11] 원문: "원고들이 이 사건 아파트를 각 분양받은 후" -/
  f3 : w.cause = .sale
  /-- [s11] 원문: "공급계약에 따라 잔금납부유예분을 일정 범위 내에서 시세하락분과 상계처리한 사실" -/
  f4 : w.postEvent = some .priceCut
  /-- [s11] 원문: "아파트에 관한 각 소유권이전등기를 마친 사실, 그런데 이 사건 아파트의 시세가 입주지정 만료일부터 약 2년이 지난 시점에 분양금보다 하락하자" -/
  f5 : w.postAfter = some true

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → Acquired w ∧ ClaimStands w := by
  intro hs
  refine ⟨?_, hf.f5, ?_⟩
  · simp only [Acquired, hf.f3]
    exact Or.inl ⟨hf.f2, by rw [hf.f3]; intro h; cases h⟩
  · simp only [hf.f4]
    exact ⟨hf.f2, hs⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .sale
    registeredOwn := True
    postEvent := some .priceCut
    postAfter := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2015Du57345
