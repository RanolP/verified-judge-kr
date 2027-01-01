import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1991-04-23 선고 90누9339 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-04-23_90누9339.md` (sha256 `0ff78f0c26ef8345…`).
문장 대장: `docs/vat29/ledger/90누9339.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C90Nu9339

namespace I1

/-!
## 쟁점 90누9339-1 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함된다
[s9] 원문: "월세 상당액은 부가가치세의 과세대상이 된다 할 것이고"

이 판결이 스스로 세운 법리로 증명함: amortizedLump
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이를 임대분양기간 중의 월수로 나누어 매월 균등하게 공제처리하므로써" -/
  f1 : w.item = .monthlyOffsetOfLumpSum
  /-- [s9] 원문: "임대기간 종료 후에는 임대분양금을 반환할 필요가 없도록 하되" -/
  f2 : w.refundedAtEnd = some false

theorem holding (w : World) (hf : Findings w) : Included w := by
  simp only [Included, hf.f1]
  exact Or.inl hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .monthlyOffsetOfLumpSum
    refundedAtEnd := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.TaxBase.Cases.C90Nu9339
