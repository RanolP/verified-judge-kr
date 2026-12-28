import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2000-03-23 선고 99다67529 (주주권확인등)

원문: precedent-kr `민사/대법원/대법원_2000-03-23_99다67529.md` (sha256 `f6ea1be585c8b5d5…`).
문장 대장: `docs/corpnull429/ledger/99다67529.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C99Da67529

namespace I1

/-!
## 쟁점 99다67529-1 — 보정용

법원의 결론: 주권발행 전 주식 양도가 회사에 효력이 있다
[s9] 원문: "주권 교부나 명의개서 여부와 상관없이 피고 1의 이 사건 주식의 양도 의사표시만으로 원고에게 양도되어 증여의 이행이 완료되었다고 할 것이니"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 주식의 양도 당시는 피고 회사의 성립일로부터 6월이 경과한 후이고" -/
  f1 : w.sixPassed = some true
  /-- [s9] 원문: "주권이 발행되기 전이어서" -/
  f2 : w.certIssued = some false

theorem holding (w : World) (hf : Findings w) : TransferOk w := by
  exact Or.inl ⟨hf.f2, Or.inl (Or.inl hf.f1)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sixPassed := some true
    certIssued := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 99다67529-2 — 보정용

법원의 결론: 주식 양수인이 주주다
[s14] 원문: "이 사건 주식을 양수한 그 제3자가 이 사건 주식의 주주가 될 수는 없는 것이어서 원고에게 이 사건 주식의 주주권을 귀속시키는 것이 불가능한 상태가 되었다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: transfer_by_intent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 주식의 양도 당시는 피고 회사의 성립일로부터 6월이 경과한 후이고" -/
  f1 : w.sixPassed = some true
  /-- [s9] 원문: "주권이 발행되기 전이어서" -/
  f2 : w.certIssued = some false
  /-- [s9] 원문: "피고 1의 이 사건 주식의 양도 의사표시만으로 원고에게 양도되어" -/
  f3 : w.transferMade = some true

theorem holding (w : World) (hf : Findings w) : HoldsShares w := by
  exact ⟨hf.f3, Or.inl ⟨hf.f2, Or.inl (Or.inl hf.f1)⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sixPassed := some true
    certIssued := some false
    transferMade := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C99Da67529
