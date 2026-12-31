import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 1996-02-09 선고 95누3596 (취득세가산세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-02-09_95누3596.md` (sha256 `e5ff811c631709e9…`).
문장 대장: `docs/nts48/ledger/95누3596.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C95Nu3596

namespace I1

/-!
## 쟁점 95누3596-1 — hold-out(사후 검증)

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s12] 원문: "납부의무불이행에 관하여 정당한 사유가 있다고 할 수는 없다"

이 판결이 스스로 세운 법리로 증명함: deferral_pending
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "유예신청한 신고세액을 납부하지 아니한 채 납부기한을 도과" -/
  f1 : w.reportedShort = true
  /-- [s11] 원문: "자진신고납부기한은 취득일로부터 30일 이내인 같은 해 9. 22." -/
  f2 : w.deadline = some 19930922
  /-- [s11] 원문: "신고세액 중 금 2,741,542,000원에 대하여 징수유예신청을 하는 한편" -/
  f3 : w.deferralRequested = true
  /-- [s11] 원문: "피고는 위 자진신고납부기한이 경과한 1993. 10. 6. 원고의 징수유예신청을 받아들여" -/
  f4 : w.deferralDecidedOn = some 19931006

theorem holding (w : World) (hf : Findings w) : NotExcusing w .deferralRequest := by
  exact .deferral hf.f3 hf.f2 hf.f4 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true
    deadline := some 19930922
    deferralRequested := true
    deferralDecidedOn := some 19931006 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Penalty.Cases.C95Nu3596
