import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1993-11-23 선고 93누15113 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-11-23_93누15113.md` (sha256 `c38a433d6691bd4b…`).
원심: 서울고등법원 1993-06-03 선고 92구15484, precedent-kr `세무/하급심/서울고등법원_1993-06-03_92구15484.md` (sha256 `fcf391162088c9be…`).
문장 대장: `docs/metro13/ledger/93누15113.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C93Nu15113

namespace I2

/-!
## 쟁점 93누15113-2 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s20] 원문: "위 부동산이 등록세중과대상이 아니라고 한 원심판단 또한 당원과 같은 취지에서 한 판단으로 정당하다"

**미증명** (rule_gap): 하급심으로 업종(a24)과 처분 근거(a12)를 채웠다. Excepted w에는 ¬Recaptured가 필요한데 규칙에는 기한 안에 직접 사용했다는 것을 말할 원자 사실이 없고(unusedUntil만 있다), 약한 목표 ExemptUse w는 판단 전제 둘의 연접이어서 증명으로 치지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s20] 원문: "이 사건 제1, 2부동산등기는 등록세중과대상에서 제외되어야 한다고 판단하였는바" -/
  f4 : w.tax = .registration
  /-- [원심 서울고등법원 1993-06-03 선고 92구15484 · a12] 원문: "지방세법 제138조 제1항 제3호의 세율을 적용하여 산출한 세액에서"
  상급심에서 파기·배척되지 않음: 처분의 경위·인정사실(다툼 없는 사실)이고 상고심에서 다투어지지 않았다. -/
  f5 : w.basis = .metroCorp

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "위 부동산은 법인의 관광호텔업 수행에 필요적으로 소요되는 고정재산재적 성질을 갖는 것으로서" -/
  a1 : w.directUse
  /-- [원심 서울고등법원 1993-06-03 선고 92구15484 · a24] 원문: "관광호텔업 등의 사업목적에 따라"
  상급심이 수긍함: [s20] "위 부동산이 등록세중과대상이 아니라고 한 원심판단 또한 당원과 같은 취지에서 한 판단으로 정당하다" -/
  a2 : w.exemptIndustry

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    directUse := True
    exemptIndustry := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Metro.Cases.C93Nu15113
