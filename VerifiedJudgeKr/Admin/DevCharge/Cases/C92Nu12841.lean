import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1993-05-11 선고 92누12841 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1993-05-11_92누12841.md` (sha256 `60772497177e88b5…`).
문장 대장: `docs/devcharge5/ledger/92누12841.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C92Nu12841

namespace I1

/-!
## 쟁점 92누12841-1 — 보정용

법원의 결론: 그 쟁점의 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s21] 원문: "이는 위 시행령의 규정에 대한 법리오해의 위법을 저지른 것이라 할 것이다"

**미증명** (court_undetermined): 대법원은 분양을 소유권 이전 등으로 한정한 옛 시행령 제8조 제2항이 무효라고만 하고 파기환송했다. 준공 전에 분양을 마쳤다는 사실(1989. 7.)은 원고의 주장으로만 나오고 인정되지 않아 처분이 삼은 준공시점이 잘못됐는지는 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "대지조성사업을 포함한 주택건설사업계획의 승인을 받고" -/
  f1 : w.kind = some .housing
  /-- [s20] 원문: "1989.4.10. 안동시 태화동 산 45의 1 외 5필지의 토지 중 10,283㎡(이 사건 토지)에 관하여 대지조성사업을 포함한 주택건설사업계획의 승인을 받고" -/
  f2 : w.permitDate = some 19890410
  /-- [s20] 원문: "10,283㎡(이 사건 토지)" -/
  f3 : w.permitArea = some 1028300
  /-- [s20] 원문: "주택건설사업계획의 승인을 받고" -/
  f4 : w.planApproved = some true
  /-- [s20] 원문: "1989.4.10.부터 1990.12.21.까지 전기간을" -/
  f5 : w.assumedEnd = some .approval

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .housing
    permitDate := some 19890410
    permitArea := some 1028300
    planApproved := some true
    assumedEnd := some .approval }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C92Nu12841
