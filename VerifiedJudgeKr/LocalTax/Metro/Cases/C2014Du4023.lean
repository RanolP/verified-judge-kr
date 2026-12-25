import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2014-06-26 선고 2014두4023 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-06-26_2014두4023.md` (sha256 `c55932db8682b2b3…`).
문장 대장: `docs/metro13/ledger/2014두4023.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2014Du4023

namespace I1

/-!
## 쟁점 2014두4023-1 — 보정용

법원의 결론: 중과하지 않는다
[s21] 원문: "원심의 위와 같은 사실인정과 판단은 정당하다"

이 판결이 스스로 세운 법리로 증명함: branch_staff
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2013. 3. 23. 법률 제11690호로 개정되기 전의 것) 제13조 제2항 제1호" -/
  f1 : w.lawBefore = some 11690
  /-- [m1] 원문: "구 지방세법 시행령(2013. 3. 23. 대통령령 제24425호로 개정되기 전의 것) 제27조 제3항" -/
  f2 : w.decreeBefore = some 24425
  /-- [s22] 원문: "취득세 중과세 요건인 ‘지점 또는 분사무소의 설치’" -/
  f3 : w.basis = .metroCorp
  /-- [s14] 원문: "이 사건 골프장 용지와 건물의 취득에 관하여 취득세 등을 중과세한 이 사건 처분" -/
  f4 : w.tax = .acquisition
  /-- [s22] 원문: "취득세 중과세 요건인 ‘지점 또는 분사무소의 설치’" -/
  f5 : w.eventKind = .branch
  /-- [s12] 원문: "대도시인 인천 서구 (주소 2 생략) 등에 있는 이 사건 골프장 용지와 건물" -/
  f6 : w.propPlace = some .capital

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "원고가 소외 2 회사를 통하여 이 사건 골프장을 자신의 사업 또는 사무를 처리하기 위한 지점으로 사용하고 있다고 볼 수 없다" -/
  a1 : ¬ BranchOk w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Heavy w := by
  apply not_heavy_of_not_trigger w hf.f3
  simp only [TriggerMet, hf.f5]
  exact fun h => ha.a1 h.2.1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 11690
    decreeBefore := some 24425
    tax := .acquisition
    eventKind := .branch
    propPlace := some .capital }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨fun h => h.1⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2014Du4023
