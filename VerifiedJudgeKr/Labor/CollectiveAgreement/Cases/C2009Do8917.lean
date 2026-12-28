import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2012-01-27 선고 2009도8917 (업무방해·노동조합및노동관계조정법위반·집회및시위에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2012-01-27_2009도8917.md` (sha256 `d733c205e6286052…`).
문장 대장: `docs/cba32/ledger/2009도8917.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2009Do8917

namespace I1

/-!
## 쟁점 2009도8917-1 — 검증용(사후 검증)

법원의 결론: 쟁의행위가 찬반투표·조정 절차에서 정당성을 잃지 않는다
[s24] 원문: "노조가 그 파업을 위하여 새로이 조정절차나 찬반투표를 거칠 필요는 없으므로"

**미증명** (rule_gap): 다툰 점은 2008. 1. 23. 파업에 따로 조정과 찬반투표가 필요한지다. 법원은 정당하게 개시한 쟁의행위에 밀접하게 관련된 새 쟁의사항이 부가된 경우 별도의 절차가 필요 없다는 법리(s23)로 답했는데 규칙에 이 법리가 없다. 앞선 투표·조정을 1. 23. 파업의 것으로 적으면 다툰 점을 전제하게 된다. 본래 쟁의행위(2007. 11. 22.)에 대해서도 '95.5%의 찬성'이 조합원 전체에 대한 비율인지, 투표자에 대한 비율인지 판결문에 없어 MajorityYes를 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "2007. 11. 22. 일단 파업을 유보하고 준법투쟁이나 피켓팅의 방법으로 쟁의행위를 하기로 하여 이를 실시한" -/
  f1 : w.strikeOn = some 20071122
  /-- [s12] 원문: "노조는 2007. 4. 23. 중앙노동위원회에 노동쟁의 조정신청을 한" -/
  f2 : w.mediationOn = some 20070423
  /-- [s12] 원문: "위 조정절차는 2007. 5. 14. 아무런 조정안도 제시되지 않은 채 조정종료된" -/
  f3 : w.mediationClosed = some true
  /-- [s12] 원문: "2007. 11. 20. 조합원을 대상으로 총파업을 위한 쟁의행위 찬반투표를 실시하여" -/
  f4 : w.voteHeld = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : MediationDone w ∧ w.voteHeld = some true := by
  exact ⟨⟨_, hf.f1, Or.inl ⟨by decide, Or.inl hf.f3⟩⟩, hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    strikeOn := some 20071122
    mediationOn := some 20070423
    mediationClosed := some true
    voteHeld := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2009Do8917
