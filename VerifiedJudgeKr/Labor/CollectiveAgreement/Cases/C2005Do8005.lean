import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2007-05-11 선고 2005도8005 (업무방해·노동조합및노동관계조정법위반)

원문: precedent-kr `형사/대법원/대법원_2007-05-11_2005도8005.md` (sha256 `309e3edb685b89d0…`).
문장 대장: `docs/cba32/ledger/2005도8005.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2005Do8005

namespace I1

/-!
## 쟁점 2005도8005-1 — 검증용(사후 검증)

법원의 결론: 쟁의행위가 찬반투표·조정 절차의 흠으로 정당성을 잃는다
[s18] 원문: "지부 차원의 파업찬반투표를 별도로 거쳐야 한다고 판단하였는바"

**미증명** (rule_gap): 다툰 점은 산업별 노동조합 전체의 찬반투표가 그 뒤 지부만의 쟁의행위에 대한 투표를 겸하는지이다. 법원은 노동조합 차원의 협약이 체결되어 쟁의행위가 끝난 이상 지부 투표를 따로 거쳐야 한다고 했다. VoteDefect는 전체의 쟁의행위를 지부 투표로 정한 경우만 담고 그 반대(지부의 쟁의행위, 전체의 투표)와 앞선 쟁의행위의 종료를 담지 않는다. s28의 '파업찬반투표를 거치지 않고'를 voteHeld = false로 옮기면 VoteDefect가 서지만, 이는 바로 그 다툰 점의 결론을 사실로 받는 것이어서 쓰지 않았다. 절차를 따를 수 없는 객관적인 사정이 없다는 판단 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "보건의료노조 차원의 파업찬반투표가 있었다고 하여" -/
  f1 : w.voteUnit = some .whole
  /-- [s28] 원문: "다른 보건의료노조 서울대병원지부 조합원들과 함께 일제히 근로를 거부한 사실" -/
  f2 : w.strikeUnit = some .branch

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    voteUnit := some .whole
    strikeUnit := some .branch }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005도8005-2 — 검증용(사후 검증)

법원의 결론: 노동위원회에 조정을 신청할 수 없었으므로 조정절차를 거치지 않은 데 대한 책임이 없다
[s12] 원문: "피고인들이 노동위원회의 조정절차를 거치지 않은 채 쟁의행위를 하였다는 공소사실 부분에 관하여 무죄라고 판단하였는바"

이 판결이 스스로 세운 법리로 증명함: registered_union_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "서울대병원지부는 노동조합 설립신고를 하지 않았으므로" -/
  f1 : w.unionRegistered = some false

theorem holding (w : World) (hf : Findings w) : CannotApplyMediation w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    unionRegistered := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.CollectiveAgreement.Cases.C2005Do8005
