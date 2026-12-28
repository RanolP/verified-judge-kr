import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2012-10-11 선고 2010마122 (운송물경매허가신청결정에대한재항고)

원문: precedent-kr `민사/대법원/대법원_2012-10-11_2010마122.md` (sha256 `b18656c2ce29569c…`).
문장 대장: `docs/rehab152/ledger/2010마122.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2010Ma122

namespace I1

/-!
## 쟁점 2010마122-1 — 보정용

법원의 결론: 공익채권이다
[s24] 원문: "이행의 선택을 한 것으로 보아야 하므로, 상대방이 갖는 청구권은 공익채권에 해당하게 된다"

이 판결이 스스로 세운 법리로 증명함: deemed_election
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "이 사건 제1항 내지 제3항 중고기계의 인도의무 및 매수인 회사의 상대방에 대한 운임 등의 지급의무는 모두 쌍방 미이행된 상태에 있었으므로" -/
  f1 : w.bothOpen = some true
  /-- [s24] 원문: "매수인 회사의 관리인이 회생절차개시 이후 회생계획안의 심리를 위한 관계인집회가 끝나기까지 위 각 해상운송계약을 해제 또는 해지하였다고 볼 아무런 자료가 없으므로" -/
  f2 : w.noRescission = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "위 각 해상운송계약은 쌍무계약으로서" -/
  a1 : w.reciprocal

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CommonClaim w := by
  exact common_of_bilateral w ⟨ha.a1, hf.f1, Or.inr (Or.inl hf.f2)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    bothOpen := some true
    noRescission := some true
    reciprocal := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2010Ma122
