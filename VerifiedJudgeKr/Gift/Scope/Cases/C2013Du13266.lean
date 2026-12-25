import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2015-10-15 선고 2013두13266 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-10-15_2013두13266.md` (sha256 `ba6a7321b0346d76…`).
문장 대장: `docs/gift2/ledger/2013두13266.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2013Du13266

namespace I1

/-!
## 쟁점 2013두13266-1 — 검증용(사후 검증)

법원의 결론: 과세할 수 없다
[s33] 원문: "법 제42조 제1항 제3호의 ‘사업양수도 등’에 해당하지 아니함은 앞서 본 바와 같으므로"

**미증명** (other): [순환] 부동산 증여가 §42①3 후단의 사업양수도 등에 해당하는지가 다툼이고, "단순한 부동산의 증여일 뿐 해당하지 않는다"는 판단 하나가 곧 결론이다.
-/

end I1

namespace I2

/-!
## 쟁점 2013두13266-2 — 검증용(사후 검증)

법원의 결론: 과세할 수 없다
[s33] 원문: "법 제2조 제3항 등에 의하여 증여세를 부과할 수 없고"

이 판결이 스스로 세운 법리로 증명함: limit_specific_corp
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "원고의 외조부인 소외인은 2006. 2. 28. 호봉건업에 이 사건 부동산을 증여하고" -/
  f1 : w.deal = .assetToCompany
  /-- [s32] 원문: "결손금이 7,896,809원에 그치는" -/
  f2 : w.deficit = some 7896809

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s33] 원문: "결손금 없는 법인에 재산을 증여하거나 결손법인에 과세대상에 이르지 않는 범위 내에서 재산을 증여한 경우에 해당" -/
  a1 : ¬ w.closed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Holds w .comprehensive := by
  intro h
  apply h.2
  refine Or.inr (Or.inl ⟨hf.f1, ?_⟩)
  rintro (hc | ⟨d, hd, hle⟩)
  · exact ha.a1 hc
  · rw [hf.f2] at hd
    cases hd
    exact absurd hle (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deal := .assetToCompany, deficit := some 7896809 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.ScopeLedger.Cases.C2013Du13266
