import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2013-01-24 선고 2010두27189 (증여세연대납세의무자지정통지처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-01-24_2010두27189.md` (sha256 `a953d3eb07255325…`).
문장 대장: `docs/gift2/ledger/2010두27189.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2010Du27189

namespace I1

/-!
## 쟁점 2010두27189-1 — 보정용

법원의 결론: 과세할 수 없다
[s15] 원문: "이 사건 처분이 적법하다고 판단한 데에는"

이 판결이 스스로 세운 법리로 증명함: void_gift
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "미성년자의 법정대리인이 그 미성년자의 재산을 자신에게 처분한 행위" -/
  f1 : w.parentIsCounterparty
  /-- [s14] 원문: "특별대리인에 의하여 행하지 아니한 이상" -/
  f2 : ¬ w.specialRepresentative

theorem holding (w : World) (hf : Findings w) : NotChargeable w := by
  exact Or.inr (Or.inl (Or.inl ⟨hf.f1, hf.f2⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    parentIsCounterparty := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.ScopeLedger.Cases.C2010Du27189
