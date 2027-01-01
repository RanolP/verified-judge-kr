import VerifiedJudgeKr.Gift.Presumption.Rules

/-!
# 대법원 1992-12-24 선고 92누10784 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-12-24_92누10784.md` (sha256 `5529ca7f31272f1f…`).
문장 대장: `docs/gift44/ledger/92누10784.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Presumption.Cases.C92Nu10784

namespace I1

/-!
## 쟁점 92누10784-1 — hold-out(사후 검증)

법원의 결론: 증여로 추정할 수 없다(요건이 없거나 양도가 없거나 적용 제외에 해당한다)
[s9] 원문: "원심의 판단은 앞서 본 당원의 견해와 일치하여 정당하고"

이 판결이 스스로 세운 법리로 증명함: trust_return
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제34조 제1항" -/
  f1 : w.statute = .inheritanceTaxAct
  /-- [s9] 원문: "1988.6.16.에 이르러 신탁해지 또는 매매를 원인으로 하여 그 남편인 원고의 명의로 지분이전등기가 경료되었으나" -/
  f2 : w.transferDate = 19880616
  /-- [s9] 원문: "그 남편인 원고의 명의로 지분이전등기가 경료되었으나" -/
  f3 : w.transferee = .spouse
  /-- [s9] 원문: "이 사건 부동산은 원래 원고가 자신의 자금으로 이를 매수 또는 신축한 것인데" -/
  f4 : w.transfereeFunded = some true
  /-- [s9] 원문: "그중 일부지분을 그의 처인 위 소외인에게 명의신탁하여 두었던 것이고" -/
  f5 : w.trustedToTransferor = some true
  /-- [s9] 원문: "명의신탁계약을 해지하여 소유 명의를 환원한 것" -/
  f6 : w.trustEnded = some true

theorem holding (w : World) (hf : Findings w) : ¬ Taxable44 w := by
  exact not_taxable44_of_noTransfer w (Or.inr (Or.inr ⟨hf.f1, Or.inr ⟨hf.f4, hf.f5, hf.f6⟩⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    statute := .inheritanceTaxAct
    transferDate := 19880616
    transferee := .spouse
    transfereeFunded := some true
    trustedToTransferor := some true
    trustEnded := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Presumption.Cases.C92Nu10784
