import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1992-05-26 선고 92누206 (해임처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1992-05-26_92누206.md` (sha256 `32f4db0c50dbb428…`).
문장 대장: `docs/admappeal27/ledger/92누206.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C92Nu206

namespace I1

/-!
## 쟁점 92누206-1 — 보정용

법원의 결론: 심판청구가 청구기간을 지나 부적법하다
[s12] 원문: "원고의 이 사건 소청심사청구는 이 사건 해임처분이 있는 날로부터 법정의 심사청구기간 180일을 도과하여 제기된 것이고"

**미증명** (no_facts): 해임처분이 있은 날과 소청심사를 청구한 날이 판결문에 없다(180일을 도과했다고만 했다). 정당한 사유가 없다는 것은 다툰 점에 대한 결론이어서 전제로 받으면 순환이고, 법의 무지는 정당한 사유가 아니라는 법리는 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원심이 확정한 바와 같이 피고가 이 사건 해임처분사실을 통지하면서 원고에게 소청심사청구기간을 알리지 아니하였다면" -/
  f1 : w.notice = some .missing
  /-- [s9] 원문: "피고가 이 사건 해임처분사실을 통지하면서 원고에게" -/
  f2 : w.thirdParty = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Unnotified w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    notice := some .missing
    thirdParty := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C92Nu206
