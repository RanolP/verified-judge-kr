import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1988-10-11 선고 87누377 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-10-11_87누377.md` (sha256 `a7986c41e584a7b4…`).
문장 대장: `docs/acq7/ledger/87누377.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C87Nu377

namespace I1

/-!
## 쟁점 87누377-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s8] 원문: "이미 성립한 조세채권의 행사에 영향을 줄 수 없다고 할 것이므로 논지는 이유 없다"

이 판결이 스스로 세운 법리로 증명함: post_rescission
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 부동산(토지)을 취득(매수)하고" -/
  f1 : w.cause = .sale
  /-- [s13] 원문: "이 사건 부동산(토지)을 취득(매수)하고" -/
  f2 : w.buyerParty
  /-- [s13] 원문: "1983.3.6. 잔금까지 지급하였으나" -/
  f3 : w.paidInFull
  /-- [s13] 원문: "1983.3.6. 잔금까지 지급하였으나" -/
  f4 : w.date = 19830306
  /-- [s13] 원문: "계약을 합의 해제하고 위 공단에 이를 다시 반환하였다는 것인바" -/
  f5 : w.postEvent = some .agreedRescission
  /-- [s13] 원문: "같은 해 5.4. 소유권이전등기도 마치지 아니한 상태에서 계약을 합의 해제하고" -/
  f6 : w.postAfter = some true

theorem holding (w : World) (hf : Findings w) : Acquired w ∧ ClaimStands w := by
  refine ⟨?_, hf.f6, ?_⟩
  · simp only [Acquired, hf.f1]
    exact Or.inr ⟨hf.f2, Or.inl hf.f3⟩
  · simp only [hf.f5]
    exact Or.inl (by rw [hf.f4]; decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := .sale
    buyerParty := True
    paidInFull := True
    date := 19830306
    postEvent := some .agreedRescission
    postAfter := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C87Nu377
