import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2001-10-12 선고 2001두274 (의사면허취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2001-10-12_2001두274.md` (sha256 `13b2222d62087965…`).
문장 대장: `docs/med66/ledger/2001두274.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2001Du274

namespace I1

/-!
## 쟁점 2001두274-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 있다
[s10] 원문: "개정된 의료법 제52조 제1항 단서에 따라 그 면허를 반드시 취소하여야 할 것이고"

이 판결이 스스로 세운 법리로 증명함: law_at_disposition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "피고가 2000. 2. 2. 의료법 제52조 제1항 단서 제1호, 제8조 제1항 제4호에 의하여 원고의 의사면허를 취소하는 이 사건 처분을 한 사실" -/
  f1 : w.dispDate = some 20000202
  /-- [s7] 원문: "원고가 1999. 9. 4. 서울지방법원으로부터 파산선고를 받고" -/
  f2 : w.bankruptOn = some 19990904
  /-- [s7] 원문: "이 사건 처분 당시 여전히 파산선고를 받고 복권되지 아니한 상태에 있었던 원고" -/
  f3 : w.restored = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "그러한 원고의 신뢰가 개정된 의료법 규정의 적용에 관한 공익상의 요구와 비교·형량하여 더 보호가치 있는 것이라고 할 수 없다" -/
  a1 : ¬ w.relianceOutweighs

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : MustRevoke w := by
  exact ⟨20000202, hf.f1, Or.inl ⟨by decide, Or.inr ⟨⟨by decide, ⟨19990904, hf.f2, by decide⟩, hf.f3⟩, Or.inr ha.a1⟩⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20000202
    bankruptOn := some 19990904
    restored := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001두274-2 — 보정용

법원의 결론: 규칙 밖의 쟁점에 대한 결론(처분 권한, 소의 이익, 절차 등)
[s10] 원문: "원고의 신뢰가 개정된 의료법 규정의 적용에 관한 공익상의 요구와 비교·형량하여 더 보호가치 있는 것이라고 할 수 없다"

**미증명** (rule_gap): 규칙은 처분 때의 법을 적용한다는 결과만 담고 있고 소급입법·신뢰보호의 형량은 다루지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "피고가 2000. 2. 2. 의료법 제52조 제1항 단서 제1호, 제8조 제1항 제4호에 의하여 원고의 의사면허를 취소하는 이 사건 처분을 한 사실" -/
  f1 : w.dispDate = some 20000202
  /-- [s7] 원문: "원고가 1999. 9. 4. 서울지방법원으로부터 파산선고를 받고" -/
  f2 : w.bankruptOn = some 19990904

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20000202
    bankruptOn := some 19990904 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.MedicalLicense.Cases.C2001Du274
