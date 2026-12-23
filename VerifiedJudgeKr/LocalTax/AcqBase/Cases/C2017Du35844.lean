import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2018-03-29 선고 2017두35844 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-03-29_2017두35844.md` (sha256 `c6c9852e167cd72a…`).
문장 대장: `docs/acq10/ledger/2017두35844.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2017Du35844

namespace I1

/-!
## 쟁점 2017두35844-1 — 검증용(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s15] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 취득세 과세표준에 포함되는 간접비용의 범위 및 도시개발사업에 관한 법리를 오해한 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2010. 3. 31. 법률 제10221호로 전부 개정되기 전의 것) 제111조 제5항 제3호" -/
  f1 : w.lawBefore = some 10221
  /-- [m1] 원문: "구 지방세법 시행령(2010. 9. 20. 대통령령 제22395호로 전부 개정되기 전의 것) 제82조의2 제1항" -/
  f2 : w.decreeBefore = some 22395
  /-- [s13] 원문: "이 사건 부담금 중 광역교통개선대책분담금, 하수도원인자부담금 및 폐기물처리부담금을 이 사건 아파트의 신축에 관한 취득세 과세표준에 포함시키고" -/
  f3 : w.costInBase = some true
  /-- [s13] 원문: "이 사건 아파트의 신축에 관한 취득세 과세표준" -/
  f4 : w.cause = some .construction

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "광역교통개선대책분담금, 하수도원인자부담금 및 폐기물처리부담금은 이 사건 도시개발사업으로 조성된 대지에 건축물을 신축하기 위한 수반행위에 소요된 필수적 간접비용인 점" -/
  a1 : w.necessaryPrep

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CostGrounded w := by
  exact ⟨hf.f3, .prep, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10221
    decreeBefore := some 22395
    costInBase := some true
    cause := some .construction
    necessaryPrep := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두35844-2 — 검증용(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s15] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 취득세 과세표준에 포함되는 간접비용의 범위 및 도시개발사업에 관한 법리를 오해한 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2010. 3. 31. 법률 제10221호로 전부 개정되기 전의 것) 제111조 제5항 제3호" -/
  f1 : w.lawBefore = some 10221
  /-- [m1] 원문: "구 지방세법 시행령(2010. 9. 20. 대통령령 제22395호로 전부 개정되기 전의 것) 제82조의2 제1항" -/
  f2 : w.decreeBefore = some 22395
  /-- [s13] 원문: "이 사건 부담금 중 나머지 항목을 이 사건 토지의 지목변경에 관한 취득세 과세표준에 포함시킨 것" -/
  f3 : w.costInBase = some true
  /-- [s13] 원문: "이 사건 토지의 지목변경에 관한 취득세 과세표준" -/
  f4 : w.cause = some .landChange
  /-- [s13] 원문: "나머지 항목인 대체산림자원조성비, 대체초지조성비, 농지보전부담금, 개발제한구역훼손(보전)부담금 및 생태계보전협력금" -/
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

namespace I4

/-!
## 쟁점 2017두35844-4 — 검증용(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s24] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 지목의 사실상 변경에 관한 법리를 오해하여 필요한 심리를 다하지 아니하는 등의 잘못이 없다"

**미증명** (no_facts): 이 쟁점에서 법원이 판단한 것은 지목변경의 시기(아파트 완공 시)와 조경공사비의 지급원인이 그 전에 생겼다는 점뿐이다. 조경공사비가 취득가격에 들어가는 근거(지목변경으로 증가한 가액에 든 비용이라는 등)를 말하는 판단 구절이 없고, 처분이 조경공사비를 과세표준에 넣었다고 말하는 구절도 없다('포함되어야 한다'는 결론뿐이다). 조경공사비의 이름 규칙(정원·부속시설물 조성비)은 대통령령 제30318호(2020. 1. 1.)부터여서 이 사건 시행령(제22395호 전)에는 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2010. 3. 31. 법률 제10221호로 전부 개정되기 전의 것) 제111조 제5항 제3호" -/
  f1 : w.lawBefore = some 10221
  /-- [m1] 원문: "구 지방세법 시행령(2010. 9. 20. 대통령령 제22395호로 전부 개정되기 전의 것) 제82조의2 제1항" -/
  f2 : w.decreeBefore = some 22395
  /-- [s23] 원문: "이 사건 토지의 지목변경에 관한 취득세의 과세표준" -/
  f3 : w.cause = some .landChange
  /-- [s23] 원문: "이 사건 조경공사비" -/
  f4 : w.costKind = some .landscape
  /-- [s23] 원문: "이 사건 토지는 이 사건 아파트가 완공됨으로써 주된 용도가 사실상 대지로 변경되었으므로, 그 전에 이미 지급되거나 지급원인이 발생한 이 사건 조경공사비" -/
  f5 : w.costBeforeAcq = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.costBeforeAcq = some true ∧ ¬ NamedIn w := by
  refine ⟨hf.f5, ?_⟩
  simp [NamedIn, hf.f4, decOn, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10221
    decreeBefore := some 22395
    cause := some .landChange
    costKind := some .landscape
    costBeforeAcq := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.LocalTax.AcqBase.Cases.C2017Du35844
