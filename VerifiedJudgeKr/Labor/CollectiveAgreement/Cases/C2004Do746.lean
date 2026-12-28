import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2008-09-11 선고 2004도746 (업무방해·노동조합및노동관계조정법위반·집회및시위에관한법률위반·국가공무원법위반(인정된죄명:청원경찰법위반))

원문: precedent-kr `형사/대법원/대법원_2008-09-11_2004도746.md` (sha256 `0d700e1aa22e29a5…`).
문장 대장: `docs/cba32/ledger/2004도746.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2004Do746

namespace I1

/-!
## 쟁점 2004도746-1 — 검증용(사후 검증)

법원의 결론: 쟁의행위가 찬반투표·조정 절차에서 정당성을 잃지 않는다
[s57] 원문: "조정종결원인과 관계없이 조정이 종료되었다면 조정절차를 거친 것으로 보아야 하므로"

**미증명** (no_facts): MediationDone w에는 쟁의행위를 시작할 때 조정이 끝나 있었거나 조정기간이 지났다는 사실이 필요하다. 판결문은 2001. 5. 25. 신청과 2001. 6. 8. 노동위원회의 권고를 말하지만 쟁의행위의 시작일은 '2001. 6.경'이라고만 하여, 6. 8.보다 뒤인지, 조정기간이 지난 뒤인지 정할 수 없다. 공익사업인지도 말하지 않는다. '조정이 종료되었다면'(s57)은 조정대상이 아니라는 권고로 끝난 것이 조정절차를 거친 것인지라는 다툰 점의 판단에 붙은 말이어서 mediationClosed 사실로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s57] 원문: "조종사 노조가 2001. 5. 25. 노동위원회에 조정을 신청하여" -/
  f1 : w.mediationOn = some 20010525
  /-- [s35] 원문: "2001. 6.경의 이 사건 쟁의행위" -/
  f2 : ∃ s, w.strikeOn = some s ∧ 20010501 ≤ s

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    mediationOn := some 20010525
    strikeOn := some 20010615 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2004Do746
