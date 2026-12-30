import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 1996-07-12 선고 96도1237 (도시계획법위반)

원문: precedent-kr `형사/대법원/대법원_1996-07-12_96도1237.md` (sha256 `215bf5095ffb8948…`).
문장 대장: `docs/plan48/ledger/96도1237.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C96Do1237

namespace I1

/-!
## 쟁점 96도1237-1 — 검증용(사후 검증)

법원의 결론: 허가를 받아야 하는 행위가 아니다
[s22] 원문: "이 사건 밭에 건축용 자재인 패널이나 철재로 된 사무실을 설치하는 행위를 가리켜 토지의 형질변경의 한 형태로 볼 수도 없다"

**미증명** (no_facts): 법원은 공소사실에 형상을 외형적으로 변경시켰다는 "구체적인 내용이 없"다고 했을 뿐 변경이 없었다고 인정하지 않아 shapeChanged = some false로 옮기지 않았다. 법원의 결론도 제4조 제1항 제1호의 형질변경이 아니라는 데 그친다. 제2호의 적치인지는 열어 두었으므로 허가 대상이 전혀 아니라는 ¬ InPermitScope는 결론보다 넓다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "같은 법 제4조 제1항 제2호에 해당하는지도 불분명하다" -/
  f1 : w.law = some .old

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 96도1237-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s29] 원문: "같은 법 제4조 제1항 제2호에 해당하는지도 불분명하다"

**미증명** (court_undetermined): 중량·부피·물건의 종류와 쌓아 둔 기간에 관한 심리가 전혀 없다고 하여 결론을 내지 않고 환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "같은 법 제4조 제1항 제2호에 해당하는지도 불분명하다" -/
  f1 : w.law = some .old

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.UrbanPlan.Cases.C96Do1237
