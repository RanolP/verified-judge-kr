import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2001-10-23 선고 2000두222 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-10-23_2000두222.md` (sha256 `608e75cc9f0c417d…`).
문장 대장: `docs/metro13/ledger/2000두222.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2000Du222

namespace I1

/-!
## 쟁점 2000두222-1 — 보정용

법원의 결론: 중과하지 않는다
[s9] 원문: "영업장과 탕비실, 창고 등의 그 부대시설 부분이 중과세 대상에 해당하지 아니한다고 판시한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: hq_business_place
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "은행 본점의 영업장 및 그 부대시설로 사용되고 있는 이 사건 건물의 제1, 2층 중 영업장과 탕비실, 창고 등의 그 부대시설 부분이 중과세 대상에 해당하지 아니한다고 판시한 것은 정당하고, 거기에 상고이유의 주장과 같은 취득세 중과대상에 관한 법리오해" -/
  f1 : w.basis = .headOffice
  /-- [s9] 원문: "취득세 중과대상에 관한 법리오해" -/
  f2 : w.tax = .acquisition
  /-- [m1] 원문: "1998. 12. 31. 법률 제5615호로 개정되기 전의 것" -/
  f3 : w.lawBefore = some 5615
  /-- [m1] 원문: "구 지방세법시행령(1994. 12. 31. 대통령령 제14481호로 개정된 것)" -/
  f4 : w.decreeAsOf = some 14481
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.decreeBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "은행 본점의 영업장 및 그 부대시설로 사용되고 있는 이 사건 건물의 제1, 2층 중 영업장과 탕비실, 창고 등의 그 부대시설 부분" -/
  a1 : ¬ w.hqOfficeUse

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Heavy w := by
  intro h
  simp only [Heavy, hf.f1] at h
  exact ha.a1 h.2.2.2.1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .headOffice
    tax := .acquisition
    lawBefore := some 5615
    decreeAsOf := some 14481 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2000Du222
