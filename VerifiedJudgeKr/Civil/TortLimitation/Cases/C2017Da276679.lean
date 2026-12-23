import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2019-08-29 선고 2017다276679 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2019-08-29_2017다276679.md` (sha256 `e766806b31325457…`).
문장 대장: `docs/tort766/ledger/2017다276679.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2017Da276679

namespace I2

/-!
## 쟁점 2017다276679-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s41] 원문: "원심으로서는 이 사건 각 차수별 계약을 통해 원고가 피고 에스케이건설에게 지급할 각 공사대금이 구체적으로 확정되었는지를 추가로 심리한 후 차수별 계약 시점을 기산점으로 삼아 원고의 손해배상채권의 소멸시효 완성 여부를 각각 판단하였어야 한다"

**미증명** (court_undetermined): 대법원은 1차 계약·총괄계약 체결일(2010. 3. 24.)에 총공사금액 전부의 손해가 현실화되었다는 원심의 기산점 판단을 받아들이지 않고, 차수별 계약으로 공사대금이 확정되었는지를 심리해 차수별 계약 시점을 기산점으로 삼아 시효 완성 여부를 각각 판단하라며 파기환송했다(s40~s42). '불법행위를 한 날'(tortOn)과 시효 완성 여부를 스스로 결론짓지 않았다. 소 제기일을 말하는 구절도 없다(s36은 '5년이 경과하여 제기되었으므로'라고만 한다). 1차 계약일(2010. 3. 24.)과 2~4차 계약 기간(2010. 3. 30.~2012. 1. 13.)은 인정사실(s17)이지만 계약일을 담을 필드가 없고 법원이 그날을 기산점으로 확정하지도 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "피고들은 공동불법행위자로서 원고가 입은 손해를 배상할 의무가 있다" -/
  f1 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s33] 원문: "원고의 손해배상채권에는 국가재정법 제96조 제1항에서 규정한 5년의 소멸시효기간이 적용되는데" -/
  a1 : longYears w = 5

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    creditor := .state }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, longYears, PublicMoney]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2017Da276679
