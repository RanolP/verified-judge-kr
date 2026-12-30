import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2020-10-15 선고 2019두40345 (부당징계구제재심판정취소)

원문: precedent-kr `일반행정/대법원/대법원_2020-10-15_2019두40345.md` (sha256 `15b36a6d918207cc…`).
문장 대장: `docs/cba32/ledger/2019두40345.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2019Du40345

namespace I1

/-!
## 쟁점 2019두40345-1 — 보정용

법원의 결론: 쟁의행위가 찬반투표·조정 절차에서 정당성을 잃지 않는다
[s15] 원문: "2차 파업에 관하여 조합원 찬반투표가 있었다고 봄이 타당하다고 판단하였다"

**미증명** (no_facts): 다툰 점은 앞서 한 찬반투표가 2차 파업에 대한 투표인지이다. '2차 파업에 관하여 조합원 찬반투표가 있었다'(s15)는 그 결론이므로 voteHeld 사실로 받지 않았다. 투표가 어느 쟁의행위에 대한 것인지를 가르는 사정(투표 당시 노동쟁의가 발생한 상태, 파업의 주된 목적)을 옮길 어휘도 없다. VoteOk w에 필요한 투표 단위와 과반수 찬성에 관한 구절도 없다.
-/

end I1

namespace I2

/-!
## 쟁점 2019두40345-2 — 보정용

법원의 결론: 쟁의행위가 찬반투표·조정 절차에서 정당성을 잃지 않는다
[s24] 원문: "조정절차가 끝나기 전에 실시되었다는 사정만으로는 2차 파업의 정당성을 부정할 수 없다고 판단하였다"

**미증명** (vocab_gap): 다툰 점은 투표의 시기인데 World에 투표한 날이나 투표와 조정절차의 선후를 적을 필드가 없다. 규칙은 투표 시기를 흠으로 보지 않을 뿐이어서 이 쟁점이 theorem에 드러나지 않는다. 또 VoteOk w·ProcedureOk w에 필요한 과반수 찬성, 투표 단위, 파업 시작일, 파업 때의 조정 종료 여부를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "노동쟁의 상태에 이른 이후에 이루어진 조합원 찬반투표" -/
  f1 : w.voteHeld = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    voteHeld := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.CollectiveAgreement.Cases.C2019Du40345
