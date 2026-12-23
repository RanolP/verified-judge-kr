import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1988-10-11 선고 87누1001 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-10-11_87누1001.md` (sha256 `75579a95357b7e07…`).
문장 대장: `docs/metro13/ledger/87누1001.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C87Nu1001

namespace I1

/-!
## 쟁점 87누1001-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s10] 원문: "본건 대지 및 건물에 관한 부동산등기를 하는 경우에 등록세중과세 대상에서 제외되는 것은 아니라고 판단한 것은 정당하고"

**미증명** (no_facts): 법원은 중과 제외 업종 단서(시행령 제101조 제1항 제3호)가 적용되지 않는다는 것만 판단했다. 본문 요건(설립·설치·전입의 종류와 날짜·장소, 부동산 소재지, 취득일·등기일, 5년 이내, 업무 사용)을 말하는 구절이 판결문에 없어 Heavy w, TriggerMet w, Scope w 어느 것도 끌어낼 수 없다. 단서가 적용되지 않는다는 부분(¬ ExemptUse w)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [m1] 원문: "지방세법 제138조 제1항 제3호" -/
  f4 : w.basis = .metroCorp
  /-- [s10] 원문: "본건 대지 및 건물에 관한 부동산등기를 하는 경우에 등록세중과세 대상에서 제외되는 것은 아니라고" -/
  f5 : w.tax = .registration

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "본건 대지 및 건물을 그 제품판매를 위한 직매장용으로 취득하여 그 용도로 사용하고 있는 이상" -/
  a1 : ¬ w.directUse

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ExemptUse w := by
  exact not_exemptUse_of_not_direct w ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C87Nu1001
