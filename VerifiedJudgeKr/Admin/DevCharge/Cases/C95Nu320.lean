import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1995-12-05 선고 95누320 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1995-12-05_95누320.md` (sha256 `3bb5e45f74ef1b28…`).
문장 대장: `docs/devcharge5/ledger/95누320.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C95Nu320

namespace I1

/-!
## 쟁점 95누320-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 원심)이 삼은 부과 종료 시점이 잘못됐다
[s17] 원문: "이 사건 개발부담금부과처분은 법 시행 이전에 이미 사업시행이 완료된 개발사업에 대하여 한 것으로서 위법하다고 할 것이다"

**미증명** (no_facts): 처분이 어느 사건을 종료 시점으로 삼았는지(assumedEnd)를 말하는 구절이 없어 착공이 그보다 앞섰다고 적을 수 없다. 순환: 법 시행 전에 대지조성사업이 완료됐다는 구절은 다툰 결론이고, 인정사실은 1990. 1. 1. 무렵 골조공사까지 끝났다는 것뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "1993. 6. 11. 법률 제4563호로 개정되기 전의 것" -/
  f1 : w.oldActApplied = some true
  /-- [s17] 원문: "민영주택(아파트)건설사업계획승인을 받아 주택건설사업을 시행함에 있어서" -/
  f2 : w.kind = some .housing
  /-- [s17] 원문: "민영주택(아파트)건설사업계획승인을 받아" -/
  f3 : w.planApproved = some true
  /-- [s17] 원문: "아파트 건설을 위하여 대지조성사업을 함께 시행하였는데" -/
  f4 : w.landWork = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    oldActApplied := some true
    kind := some .housing
    planApproved := some true
    landWork := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C95Nu320
