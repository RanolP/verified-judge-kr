import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1992-12-08 선고 92누7542 (토지분할거부처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1992-12-08_92누7542.md` (sha256 `6c6fd7ada5d5b392…`).
문장 대장: `docs/admappeal27/ledger/92누7542.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C92Nu7542

namespace I1

/-!
## 쟁점 92누7542-1 — 보정용

법원의 결론: 심판청구가 청구기간 안에 있었다(또는 기간이 지나지 않았다)
[s20] 원문: "이 사건 1991.4.25.자 토지분할신청 거부처분에 대하여 적법하게 행정심판을 제기한 후 이 사건 소를 제기하였음이 인정되므로"

**미증명** (no_facts): 행정심판을 제기한 날이 판결문에 없다. 법원은 "적법하게 행정심판을 제기"했다고만 했다. 동일한 내용의 신청을 다시 거절하면 새 처분이고 기간은 각 처분을 기준으로 진행한다는 법리(s19)도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "원고가 피고에게 이 사건 토지분할신청을 함에 있어, 분할신청에 있어 필수적인 지적측량을 대한지적공사 수정구출장소가 거부하므로 이를 시정해 줄 것을 그 감독기관인 피고에게 아울러 요청한 사실과 피고가 이를 모두 거부한 사실" -/
  f1 : w.thirdParty = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    thirdParty := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C92Nu7542
