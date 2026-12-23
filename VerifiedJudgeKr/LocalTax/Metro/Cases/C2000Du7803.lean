import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2001-04-24 선고 2000두7803 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-04-24_2000두7803.md` (sha256 `1e9e09e7effccec1…`).
문장 대장: `docs/metro13/ledger/2000두7803.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2000Du7803

namespace I1

/-!
## 쟁점 2000두7803-1 — 보정용

법원의 결론: 중과한다(중과 처분이 적법하다)
[s10] 원문: "이 사건 임대 부분이 법 제138조 제1항 제3호 소정의 중과세 제외대상이라는 원고 주장을 배척한 조치는 위와 같은 법리에 따른 것으로서 정당하고"

**미증명** (no_facts): 법원은 중과 제외 업종 단서의 '직접 사용' 요건만 판단했다. 본문 요건(지점 설치와 그 날짜·소재지, 부동산 소재지, 등기일·취득일, 5년 이내·관계 요건)을 말하는 인정사실 문장이 판결문에 없어 `Heavy w`·`TriggerMet w`·`Scope w`를 끌어낼 수 없다. 기한 내 미사용 추징(`Recaptured w`)도 법원이 판단하지 않았다. 단서가 적용되지 않는다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 임대 부분이 법 제138조 제1항 제3호 소정의 중과세 제외대상이라는 원고 주장을 배척한 조치" -/
  f1 : w.basis = .metroCorp
  /-- [s10] 원문: "등록세 중과세 제외대상에 관한 법리오해의 위법이 없다" -/
  f2 : w.tax = .registration
  /-- [m1] 원문: "구 지방세법(1998. 12. 31. 법률 제5615호로 개정되기 전의 것) 제138조 제1항" -/
  f3 : w.lawBefore = some 5615
  /-- [m1] 원문: "구 지방세법시행령(1998. 7. 16. 대통령령 제15835호로 개정되기 전의 것)" -/
  f4 : w.decreeBefore = some 15835
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.decreeAsOf = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고는 이 사건 임대 부분을 임대업에 사용하고 있는 것이지 구 사회간접자본시설에대한민간자본유치촉진법(1998. 12. 31. 법률 제5624호 사회간접자본시설에대한민간투자법으로 전문 개정되기 전의 것) 제2조 소정의 노상주차장업에 직접 사용하고 있다고 할 수 없다" -/
  a1 : ¬ w.directUse

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ExemptUse w := by
  exact not_exemptUse_of_not_direct w ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5615
    decreeBefore := some 15835 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2000Du7803
