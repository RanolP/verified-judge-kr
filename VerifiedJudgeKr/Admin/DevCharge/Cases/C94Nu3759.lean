import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1994-11-25 선고 94누3759 (개발이익부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1994-11-25_94누3759.md` (sha256 `c4c260efb3ccefb0…`).
문장 대장: `docs/devcharge5/ledger/94누3759.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C94Nu3759

namespace I1

/-!
## 쟁점 94누3759-1 — 검증용(사후 검증)

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖추지 못했다(또는 부과 대상에서 빠진다)
[s8] 원문: "기준면적 3,300㎡에 미달함으로써 개발부담금 부과대상사업의 규모에 해당되지 아니한다"

**미증명** (rule_gap): 순환: 원고 토지만으로 3,300㎡에 못 미치는 것은 사실에서 나오지만, 다툰 것은 연합조합과 공동으로 시행했는지다. 단독 명의·계산의 도급계약, 별도 가사용승인 같은 사실에서 공동시행이 아니라는 결론을 끌어내는 규칙이 없고, "실질적으로는 별개의 사업을 단독으로 시행"했다는 평가를 받으면 다툰 결론을 되풀이한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "대지조성사업을 포함한 민영주택건설사업계획을 피고에게 제출하여" -/
  f1 : w.kind = some .housing
  /-- [s8] 원문: "6필지의 토지 합계 2,834㎡ 지상에 조합원의 주택을 건축하기 위하여" -/
  f2 : w.permitArea = some 283400
  /-- [s8] 원문: "같은 해 12.21. 주택건설사업계획변경승인을 받았고" -/
  f3 : w.permitDate = some 19891221
  /-- [s8] 원문: "같은 해 12.21. 주택건설사업계획변경승인을 받았고" -/
  f4 : w.planApproved = some true
  /-- [s8] 원문: "26필지의 토지 합계 38,256㎡ 지상에서" -/
  f5 : w.otherArea = some 3825600

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .housing
    permitArea := some 283400
    permitDate := some 19891221
    planApproved := some true
    otherArea := some 3825600 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C94Nu3759
