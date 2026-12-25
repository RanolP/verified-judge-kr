import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2026-04-02 선고 2022두33507 (법인(원천)세경정거부처분취소청구의소[국내 미등록 상표권의 양도대가가 국내원천소득에 해당하는지 문제 된 사건])

원문: precedent-kr `세무/대법원/대법원_2026-04-02_2022두33507.md` (sha256 `d0667206c80d255c…`).
문장 대장: `docs/pit127/ledger/2022두33507.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2022Du33507

namespace I1

/-!
## 쟁점 2022두33507-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s27] 원문: "제14조 제4항 제b호의 해석에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: variable_consideration
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "상표(이하 ‘이 사건 상표’라 한다)를 미화 210만 달러에 양수하였고" -/
  f1 : w.asset = some .trademark
  /-- [s10] 원문: "미화 210만 달러에 양수" -/
  f2 : w.lumpSumPrice = some 2100000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "장래에 일정한 불확정적인 조건의 성취를 전제로 지급을 약정한 ‘조건부 변동대가’에 해당한다고 볼 수 없음" -/
  a1 : ¬ w.contingentConsideration

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ TransferRoyaltyB w := by
  intro h
  exact ha.a1 h.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .trademark
    lumpSumPrice := some 2100000 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2022두33507-2 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s44] 원문: "이 사건 소득에 대하여 우리나라에 과세권이 없다고 본 결론은 정당하고"

이 판결이 스스로 세운 법리로 증명함: capital_asset
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "미국 법률에 따라 설립된" -/
  f1 : w.payeeUsLaw = true
  /-- [s10] 원문: "상표(이하 ‘이 사건 상표’라 한다)를 미화 210만 달러에 양수하였고" -/
  f2 : w.asset = some .trademark

theorem holding (w : World) (hf : Findings w) : ExemptCapitalGain w := by
  exact ⟨hf.f1, Or.inl hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payeeUsLaw := true
    asset := some .trademark }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Withholding.Cases.C2022Du33507
