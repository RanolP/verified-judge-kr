import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1980-01-29 선고 79다1322 (주주총회결의부존재확인)

원문: precedent-kr `민사/대법원/대법원_1980-01-29_79다1322.md` (sha256 `af79be74fd51a75f…`).
문장 대장: `docs/shmeet376/ledger/79다1322.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C79Da1322

namespace I1

/-!
## 쟁점 79다1322-1 — hold-out(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s8] 원문: "원고가 피고 회사의 주주·이사·채권자임을 전제로 한 이건 소는 확인의 이익이 없어 부적법하다고 하여 이를 각하하였는 바, 기록에 비추어 보니, 원심의 위와 같은 사실인정이나 판단은 적법하며"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1976.2.25자 이건 주주총회" -/
  f1 : w.meetingDate = some 19760225
  /-- [s8] 원문: "원고가 피고 회사의 주주·이사·채권자임을 전제로 한 이건 소" -/
  f2 : w.claimsAs = some [.shareholder, .director, .creditor]
  /-- [s8] 원문: "위 소외 2에게 위 주권 30,000주 및 주권양도증을 교부하여 주었고" -/
  f3 : w.certIssued = some true
  /-- [s8] 원문: "원고에게 양도하는 계약을 체결하였으나, 이에 따른 주권 및 양도증서의 교부는 없었으며" -/
  f4 : w.certGiven = some false
  /-- [s8] 원문: "주주총회 결의나 이사회 결의가 원고를 이사 및 대표이사로 선임하였다는 주주총회 의사록, 이사회 의사록을 임의로 작성하여" -/
  f5 : w.elected = some false
  /-- [s8] 원문: "원고가 채권자로서의 권리 또는 지위에 현실적으로 직접 어떤 구체적인 영향을 받고 있다는 것에 관한 주장과 입증이 없는" -/
  f6 : w.effectPleaded = some false

theorem holding (w : World) (hf : Findings w) : ClaimFails w := by
  refine ⟨_, hf.f2, by simp, ?_⟩
  intro c hc
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hc
  rcases hc with rfl | rfl | rfl
  · exact Or.inr ⟨hf.f3, hf.f4⟩
  · exact hf.f5
  · exact hf.f6

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 19760225
    claimsAs := some [.shareholder, .director, .creditor]
    certIssued := some true
    certGiven := some false
    elected := some false
    effectPleaded := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C79Da1322
