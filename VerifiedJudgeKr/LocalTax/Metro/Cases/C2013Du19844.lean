import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2014-02-13 선고 2013두19844 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-02-13_2013두19844.md` (sha256 `37c5cc4ecd1b269e…`).
문장 대장: `docs/metro13/ledger/2013두19844.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2013Du19844

namespace I1

/-!
## 쟁점 2013두19844-1 — 보정용

법원의 결론: 중과하지 않는다
[s13] 원문: "등록세 중과제외업종에 관한 부동산등기에 해당한다고 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2010. 1. 1. 법률 제9924호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 9924
  /-- [m1] 원문: "구 지방세법 시행령(2008. 2. 29. 대통령령 제20708호로 개정되기 전의 것) 제101조 제1항 제3호" -/
  f2 : w.decreeBefore = some 20708
  /-- [s13] 원문: "원고가 대도시 내에서 지점을 설치한 후 5년 이내인 2008. 1. 10. 마친 이 사건 부동산등기" -/
  f3 : w.basis = .metroCorp
  /-- [s13] 원문: "등록세 중과제외업종에 관한 부동산등기" -/
  f4 : w.tax = .registration
  /-- [s13] 원문: "원고가 대도시 내에서 지점을 설치한 후 5년 이내인 2008. 1. 10. 마친 이 사건 부동산등기" -/
  f5 : w.eventKind = .branch
  /-- [s13] 원문: "원고가 대도시 내에서 지점을 설치한 후 5년 이내인 2008. 1. 10. 마친 이 사건 부동산등기" -/
  f6 : w.regDate = some 20080110
  /-- [s13] 원문: "원고가 대도시 내에서 지점을 설치한 후 5년 이내인 2008. 1. 10. 마친 이 사건 부동산등기" -/
  f7 : w.eventPlace = some .seoul ∨ w.eventPlace = some .capital

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "영화상영관을 운영하는 사업에 관한 것으로서 그 사업이 사회기반시설에 대한 민간투자법이 정한 방식과 절차에 따라 시행되는지와 관계없이 등록세 중과제외업종" -/
  a1 : w.exemptIndustry
  /-- [s13] 원문: "이 사건 부동산등기는 영화상영관을 운영하는 사업에 관한 것으로서" -/
  a2 : w.directUse

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ExemptUse w := by
  exact ⟨ha.a1, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9924
    decreeBefore := some 20708
    eventKind := .branch
    regDate := some 20080110
    eventPlace := some .seoul
    exemptIndustry := True
    directUse := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2013Du19844
