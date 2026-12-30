import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2022-12-22 선고 2020도16420 (사기·전자금융거래법위반·교통사고처리특례법위반(치상)·도로교통법위반(무면허운전)·도로교통법위반(음주운전)[전동킥보드 음주운전 행위에 대하여 구 도로교통법위반(음주운전)죄로 기소된 사안에서, 재판 진행 중 개정 도로교통법(2020. 6. 9. 법률 제17371호로 개정된 것, 이하 같다)의 시행에 따라 법정형이 종전보다 가벼워진 사안])

원문: precedent-kr `형사/대법원/대법원_2022-12-22_2020도16420.md` (sha256 `edb88023a7628d0d…`).
문장 대장: `docs/jeop326/ledger/2020도16420.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2020Do16420

namespace I1

/-!
## 쟁점 2020도16420-1 — 보정용

법원의 결론: 이 영역에서 다룬 면소·공소기각 사유에 관한 결론이 없다(다른 쟁점의 판결)
[s77] 원문: "구성요건을 규정한 형벌법규 자체의 개정에 따라 형이 가벼워진 경우에 해당함이 명백하므로"

**미증명** (other): 면소 사유가 있는지를 판단하지 않았다. 형이 폐지된 것이 아니라 가벼워진 경우여서 형법 제1조 제2항에 따라 신법으로 처벌한다는 결론이고(원심 파기는 판결 후 형의 변경), 형사소송법 제326조 제4호에 관한 말은 일반 법리다. 형이 가벼워진 경우의 신법 적용은 규칙이 다루지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "별도의 경과규정을 두고 있지 아니하다" -/
  f1 : w.savingClause = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    savingClause := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2020Do16420
