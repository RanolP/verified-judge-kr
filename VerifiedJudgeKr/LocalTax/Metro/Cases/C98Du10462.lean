import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1999-11-26 선고 98두10462 (등록세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-11-26_98두10462.md` (sha256 `840374bee2cd3451…`).
문장 대장: `docs/metro13/ledger/98두10462.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C98Du10462

namespace I1

/-!
## 쟁점 98두10462-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s9] 원문: "원고 앞으로 경료한 소유권이전등기가 등록세 중과세 제외대상이라는 원고의 주장을 배척한 조치는 위와 같은 법리에 따른 것으로서 정당하고"

**미증명** (no_facts): 법원은 제외 업종 단서가 적용되지 않는다는 것만 판단했다. `Heavy w`에 필요한 지점의 소재지(대도시 안이라는 문장이 없다. 피고 표시뿐이다), 지점의 실질·사업자등록(`BranchOk`), 부동산 소재지, 범위 요건의 `related`(당해 지점과 관계되어 취득)를 말하는 구절이 없다. 등기일·취득일도 없다. 5년 이내와 단서 불적용만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(1998. 12. 31. 법률 제5615호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 5615
  /-- [m1] 원문: "구 지방세법시행령(1997. 10. 1. 대통령령 제15489호로 개정되기 전의 것) 제101조 제1항 제8호, 제102조 제2항" -/
  f2 : w.decreeBefore = some 15489
  /-- [m1] 원문: "구 지방세법(1998. 12. 31. 법률 제5615호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f3 : w.basis = .metroCorp
  /-- [s9] 원문: "원고 앞으로 경료한 소유권이전등기가 등록세 중과세 제외대상이라는 원고의 주장을 배척한 조치" -/
  f4 : w.tax = .registration
  /-- [s9] 원문: "101호에 원고가 원고 은행 도봉지점을 설치한 뒤" -/
  f5 : w.eventKind = .branch

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고가 원고 은행 도봉지점을 설치한 뒤 소외 회사로부터 5년의 기간 내에 이를 분양받아 그 소유권이전등기를 경료한 것" -/
  a1 : Within5y w
  /-- [s9] 원문: "법시행령 제101조 제1항 제8호 소정의 '도·소매업진흥법에 의하여 개설허가를 받은 도·소매업'에 해당되지 않는다는 이유로" -/
  a2 : ¬ w.exemptIndustry

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Within5y w ∧ ¬ Exempt w := by
  exact ⟨ha.a1, fun e => ha.a2 e.1.1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5615
    decreeBefore := some 15489
    eventKind := .branch
    eventDate := some 19930101
    acqDate := some 19960101 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨⟨19930101, 19960101, rfl, rfl, by decide, by decide⟩, by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C98Du10462
