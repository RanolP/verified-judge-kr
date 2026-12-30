import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2019-04-23 선고 2016두42654 (공정대표의무위반심판취소)

원문: precedent-kr `일반행정/대법원/대법원_2019-04-23_2016두42654.md` (sha256 `ae36ff6a35170863…`).
문장 대장: `docs/cba32/ledger/2016두42654.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2016Du42654

namespace I1

/-!
## 쟁점 2016두42654-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나(심리 미진 파기환송 등) 이 영역의 다른 결론이다
[s43] 원문: "원고들이 사업조합에 대하여 지시권을 행사하여 이 사건 지원금이 공공운수노동조합에 지급·분배될 수 있도록 시정할 수 있는지에 관하여 판단하였어야 한다"

**미증명** (court_undetermined): 대법원이 다룬 점은 지원금을 직접 주지 않는 사용자들이 시정명령의 상대방이 될 수 있는지이고, 위임관계와 지시권을 더 심리하라며 파기환송했다. 사용자들이 공정대표의무를 위반했는지는 결론 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고보조참가인 전국공공운수사회서비스노동조합과의 교섭창구 단일화 절차를 거쳐" -/
  f1 : w.participated = some true
  /-- [s18] 원문: "이 돈을 공공운수노동조합에 분배하거나 해당 노동조합의 조합원을 위해 사용하지 않고 교섭대표노동조합을 위해서만 사용하였다" -/
  f2 : w.treatment = some .money
  /-- [s18] 원문: "이 돈을 공공운수노동조합에 분배하거나 해당 노동조합의 조합원을 위해 사용하지 않고 교섭대표노동조합을 위해서만 사용하였다" -/
  f3 : w.differed = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    participated := some true
    treatment := some .money
    differed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2016Du42654
