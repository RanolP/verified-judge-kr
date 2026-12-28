import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 서울중앙지방법원 2010-12-23 선고 2010노2641 (업무방해)

원문: precedent-kr `형사/하급심/서울중앙지방법원_2010-12-23_2010노2641.md` (sha256 `0c775ae4761d9d3a…`).
문장 대장: `docs/cba32/ledger/2010노2641.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2010No2641

namespace I1

/-!
## 쟁점 2010노2641-1 — 검증용(사후 검증)

법원의 결론: 쟁의행위가 찬반투표·조정 절차에서 정당성을 잃지 않는다
[s110] 원문: "이 사건 각 쟁의행위에 절차적 위법은 없다고 할 것이다"

**미증명** (rule_gap): 다툰 점은 2008년에 한 조정신청과 찬반투표로 2009. 9.의 파업까지 할 수 있는지, 다시 거쳐야 하는지이다. 법원은 종전 근로조건에 관한 주장의 불일치가 해소되지 않아 다시 거칠 필요가 없다고 했다. 규칙은 종전 절차의 효력이 이어지는 범위를 다루지 않으므로, 2008년 절차로 VoteOk나 MediationDone을 세우면 다툰 점을 건너뛴다. 그래서 2008년에 조정이 종료된 사실(s50)도 이 파업의 mediationClosed로 옮기지 않았다. 일부 직종만의 파업이라 쟁의단위를 정하는 어휘도 없다. 2008년 투표의 찬성이 조합원 과반수였다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s98] 원문: "2009. 9. 8.과 16.자 파업의 동기" -/
  f1 : w.strikeOn = some 20090908
  /-- [s99] 원문: "2008. 10. 17. 노동위원회 조정신청을 하였으나 조정이 이루어지지 않았다" -/
  f2 : w.mediationOn = some 20081017
  /-- [s100] 원문: "2008. 10. 29.부터 2008. 10. 31.까지 쟁의행위 찬반투표를 거쳐" -/
  f3 : w.voteHeld = some true
  /-- [s100] 원문: "조합원 수 25,170명 중 찬성 15,268명으로 가결되었고" -/
  f4 : w.members = some 25170
  /-- [s100] 원문: "조합원 수 25,170명 중 찬성 15,268명으로 가결되었고" -/
  f5 : w.yes = some 15268

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : MajorityYes w := by
  exact Or.inr ⟨_, _, hf.f4, hf.f5, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    strikeOn := some 20090908
    mediationOn := some 20081017
    voteHeld := some true
    members := some 25170
    yes := some 15268 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2010No2641
