import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2002-09-27 선고 2001두3280 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-09-27_2001두3280.md` (sha256 `3e43adebcf666bca…`).
문장 대장: `docs/metro13/ledger/2001두3280.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2001Du3280

namespace I1

/-!
## 쟁점 2001두3280-1 — 보정용

법원의 결론: 중과한다(중과 처분이 적법하다)
[s10] 원문: "이 사건 부동산의 취득이 중과대상에서 제외되지 않는다고 본 원심의 판단이 정당한 이상"

**미증명** (no_facts): 법원이 판단한 것은 도시형업종 공장의 신설·증설 목적 취득에 따른 중과 제외(시행령 제102조 제3항, 시행규칙 제55조·제47조 제1항)가 적용되지 않는다는 점뿐이다. 중과의 본문 요건(처분의 근거가 제3호인지 제4호인지, 법인 설립·지점 설치·전입의 종류와 날짜·소재지, 부동산 소재지, 등기일, 5년 이내·관계 요건)을 말하는 인정사실 문장이 없다(취득 시기는 '1995년'뿐). 또 도시형업종 공장 제외는 규칙에 옮겨져 있지 않다. 단서(제외 업종)가 적용되지 않는다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 부동산은 등록세 중과대상에서 제외되지 아니한다고 판단하였다" -/
  f1 : w.tax = .registration
  /-- [m1] 원문: "구 지방세법(1995. 12. 6. 법률 제4995호로 개정되기 전의 것) 제138조 제1항 제3호, 제4호, 제3항" -/
  f2 : w.lawBefore = some 4995
  /-- [m1] 원문: "구 지방세법시행령(1995. 12. 30. 대통령령 제14878호로 개정되기 전의 것)" -/
  f3 : w.decreeBefore = some 14878
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.decreeAsOf = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이 사건 부동산에 신설된 공장은 중소기업진흥및제품구매촉진에관한법률의 규정에 의한 중소기업협동화사업 및 그 관리업에 해당하는 것이 아니어서 같은 법조항의 적용대상이 되지 아니함은 원심의 판시와 같다" -/
  a1 : ¬ w.exemptIndustry

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ExemptUse w := by
  exact not_exemptUse_of_not_industry w ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4995
    decreeBefore := some 14878 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2001Du3280
