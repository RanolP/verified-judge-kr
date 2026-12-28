import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1989-05-09 선고 88누5150 (해외이주알선수수료승인처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1989-05-09_88누5150.md` (sha256 `ca4e80f2310c2ae1…`).
문장 대장: `docs/admappeal27/ledger/88누5150.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C88Nu5150

namespace I1

/-!
## 쟁점 88누5150-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s16] 원문: "좀더 심리하여 적법한 전심절차를 거친 여부를 가렸어야 함에도 불구하고"

**미증명** (court_undetermined): 원고가 1987. 1. 17.까지 처분이 있음을 알았는지를 더 심리하라고 파기환송하여, 심판청구가 기간 안에 있었는지 결론을 내지 않았다. "알았다고 볼 여지가 있다"(s14), "만일 … 알고 … 질의를 한 것이라면"(s15)은 인정사실이 아니어서 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건과 같이 행정처분의 상대방이 아닌 제3자가 제기하는 사건" -/
  f1 : w.thirdParty = some true
  /-- [s15] 원문: "1987.10.14.에야 행정심판을 청구하였으므로" -/
  f2 : w.filed = some 19871014

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    thirdParty := some true
    filed := some 19871014 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C88Nu5150
