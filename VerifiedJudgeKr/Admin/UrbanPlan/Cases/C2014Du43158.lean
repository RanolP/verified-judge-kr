import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2018-03-27 선고 2014두43158 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2018-03-27_2014두43158.md` (sha256 `39d659503e6b8426…`).
문장 대장: `docs/plan48/ledger/2014두43158.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2014Du43158

namespace I1

/-!
## 쟁점 2014두43158-1 — 검증용(사후 검증)

법원의 결론: 허가를 받아야 하는 행위가 아니다
[s41] 원문: "원고는 그 부지를 조성하기 위한 별도의 형질변경허가를 받을 필요가 없었던 것으로 보인다"

**미증명** (no_facts): 순환: "조성이 완료된 기존 대지에 해당하는 토지였던 것으로 볼 수 있다"(s40)는 이 쟁점의 판단이라 onFinishedLot의 전제로 받지 않았다. 별도의 절토·성토·정지가 없었다는 것도 "경미한 행위를 하였을 것으로 보이고"(s42)라는 추측뿐이라 extraGrading을 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s40] 원문: "국토계획법 시행령 제53조 제3호 (다)목" -/
  f1 : w.law = some .land
  /-- [s30] 원문: "토지형질변경허가나 별도의 토지개발과 관련한 인가 등은 받지 않은 채 창고시설을 신축하는 내용의 건축허가를 받고" -/
  f2 : w.permitted = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    permitted := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2014Du43158
