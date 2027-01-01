import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2006-01-12 선고 2004두3984 (환급거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-01-12_2004두3984.md` (sha256 `f1db5d7fdca5f488…`).
문장 대장: `docs/pit20/ledger/2004두3984.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2004Du3984

namespace I1

/-!
## 쟁점 2004두3984-1 — 보정용

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s14] 원문: "퇴직금지급채무의 이행지체로 인한 지연손해금은 위 법조 소정의 ‘재산권에 관한 계약의 위약 또는 해약으로 인하여 받는 손해배상’으로서 기타소득에 해당한다"

이 판결이 스스로 세운 법리로 증명함: money_delay, property_claim
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "소득세법 제21조 제1항 제10호" -/
  f1 : w.era.isSome = true
  /-- [s14] 원문: "근로계약의 효과로 지급되는 퇴직금" -/
  f2 : w.origin = some .contract
  /-- [s10] 원문: "퇴직원금" -/
  f3 : w.claim = some .retirementPay
  /-- [s10] 원문: "지연손해금 10,036,478원" -/
  f4 : w.payment = some .delayDamages

theorem holding (w : World) (hf : Findings w) : ContractDamages w := by
  exact ⟨hf.f1, Or.inl ⟨hf.f2, by simp [hf.f3]⟩, Or.inl hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    era := some .y2001
    origin := some .contract
    claim := some .retirementPay
    payment := some .delayDamages }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C2004Du3984
