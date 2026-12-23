import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2018-03-29 선고 2016두61907 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-03-29_2016두61907.md` (sha256 `eaeef2d600887ccf…`).
문장 대장: `docs/acq10/ledger/2016두61907.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2016Du61907

namespace I1

/-!
## 쟁점 2016두61907-1 — 검증용(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s13] 원문: "원심의 이러한 결론은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 이 비용(광역교통개선대책분담금 등)이 취득가격에 들어가는 근거(신축을 위한 준비행위·수반행위에 필수적으로 든 비용)를 말하는 구절은 원심의 판단(s12)뿐인데, 대법원은 '원심판결의 이유 설시에 일부 적절하지 아니한 부분은 있으나' 결론만 정당하다고 했고(s13) 어느 부분이 적절하지 않은지 밝히지 않았다. 원심의 개별 판단을 이 법원이 받아들인 판단으로 둘 수 없고, 대법원이 이 부담금에 대해 직접 판단한 구절은 없다(s11은 일반 법리). 지급원인이 취득시기 이전에 생겼다는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2010. 3. 31. 법률 제10221호로 전부 개정되기 전의 것) 제111조 제5항 제3호" -/
  f1 : w.lawBefore = some 10221
  /-- [m1] 원문: "구 지방세법 시행령(2010. 9. 20. 대통령령 제22395호로 전부 개정되기 전의 것) 제82조의2 제1항" -/
  f2 : w.decreeBefore = some 22395
  /-- [s12] 원문: "이 사건 부담금 중 광역교통개선대책분담금, 하수도원인자부담금 및 폐기물처리부담금을 이 사건 건축물의 신축에 관한 취득세 과세표준에 포함시키고" -/
  f3 : w.costInBase = some true
  /-- [s12] 원문: "이 사건 건축물의 신축에 관한 취득세 과세표준" -/
  f4 : w.cause = some .construction

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10221
    decreeBefore := some 22395
    costInBase := some true
    cause := some .construction }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016두61907-2 — 검증용(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s13] 원문: "원심의 이러한 결론은 정당한 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2010. 3. 31. 법률 제10221호로 전부 개정되기 전의 것) 제111조 제5항 제3호" -/
  f1 : w.lawBefore = some 10221
  /-- [m1] 원문: "구 지방세법 시행령(2010. 9. 20. 대통령령 제22395호로 전부 개정되기 전의 것) 제82조의2 제1항" -/
  f2 : w.decreeBefore = some 22395
  /-- [s12] 원문: "이 사건 부담금 중 나머지 항목을 이 사건 부지의 지목변경에 관한 취득세 과세표준에 포함시킨 것" -/
  f3 : w.costInBase = some true
  /-- [s12] 원문: "이 사건 부지의 지목변경에 관한 취득세 과세표준" -/
  f4 : w.cause = some .landChange
  /-- [s12] 원문: "나머지 항목인 대체산림자원조성비, 대체초지조성비, 농지보전부담금, 개발제한구역훼손(보전)부담금 및 생태계보전협력금" -/
  f5 : w.costKind = some .mandatoryCharge

theorem holding (w : World) (hf : Findings w) : CostGrounded w := by
  refine ⟨hf.f3, .named, ?_⟩
  simp [CostGroundMet, NamedIn, hf.f5, decOn, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10221
    decreeBefore := some 22395
    costInBase := some true
    cause := some .landChange
    costKind := some .mandatoryCharge }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.AcqBase.Cases.C2016Du61907
