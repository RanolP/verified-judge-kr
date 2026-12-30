import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1995-11-07 선고 95누9730 (자동차운송사업계획변경인가처분취소등)

원문: precedent-kr `일반행정/대법원/대법원_1995-11-07_95누9730.md` (sha256 `dd04fa47f8728e11…`).
문장 대장: `docs/admappeal27/ledger/95누9730.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C95Nu9730

namespace I1

/-!
## 쟁점 95누9730-1 — 보정용

법원의 결론: 심판청구가 청구기간을 지나 부적법하다
[s12] 원문: "그로부터 소정의 청구기간을 경과하여 행정심판청구를 한 이 사건 제1, 2처분에 관한 취소청구는 적법한 전심절차를 거치지 아니한 것이라는 이유로 이를 각하하였는바, 원심의 위 판단은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 행정심판을 청구한 날이 판결문에 없다("소정의 청구기간을 경과하여"라고만 했다). 원고가 늦어도 1992. 5. 27.경 알았다는 것도 다툰 점에 대한 결론이고 그 바탕이 된 사실은 적혀 있지 않아, 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1989.11.8. 소외 광성여객자동차 주식회사에 대하여 한 자동차운송사업계획변경(기점연장)인가처분(이하 이 사건 제1처분이라 한다)과 1992.1.9. 피고보조참가인 유한회사 담양교통(이하 피고보조참가인이라 한다)에 대하여 한" -/
  f1 : w.thirdParty = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    thirdParty := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C95Nu9730
