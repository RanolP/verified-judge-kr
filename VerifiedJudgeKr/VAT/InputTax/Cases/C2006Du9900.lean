import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2008-09-11 선고 2006두9900 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-09-11_2006두9900.md` (sha256 `affbf8e6991cca76…`).
문장 대장: `docs/vat17/ledger/2006두9900.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2006Du9900

namespace I1

/-!
## 쟁점 2006두9900-1 — 보정용

법원의 결론: 매입세액을 공제한다
[s12] 원문: "이 사건 세금계산서상의 매입세액은 매출세액에서 공제받을 수 있다고 보아"

이 판결이 스스로 세운 법리로 증명함: late_confirmed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "2003. 11. 14.경 원고와 이 사건 부동산 매매에 따른" -/
  f1 : w.issuedPeriod = some 20032
  /-- [s9] 원문: "2003. 11. 1. 이 사건 부동산을 명도 받아" -/
  f2 : w.supplyYear = some 2003
  /-- [s12] 원문: "이 사건 세금계산서의 실제작성일이 속하는 과세기간과 사실상의 거래시기가 속하는 과세기간이 동일하므로" -/
  f3 : w.issuedAfterPeriod = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 건물의 공급시기는 원고가 이 사건 건물을 명도 받아 실제로 사용할 수 있게 된 2003. 11. 1." -/
  a1 : w.supplyPeriod = some 20032
  /-- [s12] 원문: "이 사건 세금계산서에 기재된 것과 같은 내용의 거래사실이 있었음이 분명하고" -/
  a2 : w.confirmed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excused w := by
  exact Or.inr (Or.inr (Or.inl ⟨⟨_, hf.f2, by decide⟩, ⟨_, ha.a1, hf.f1⟩, ha.a2, by simp [hf.f3]⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    issuedPeriod := some 20032
    supplyYear := some 2003
    supplyPeriod := some 20032
    confirmed := True
    issuedAfterPeriod := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2006Du9900
