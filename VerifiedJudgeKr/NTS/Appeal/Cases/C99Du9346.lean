import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 2000-01-14 선고 99두9346 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-01-14_99두9346.md` (sha256 `eff7ebd59bd51a67…`).
문장 대장: `docs/nts55/ledger/99두9346.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C99Du9346

namespace I2

/-!
## 쟁점 99두9346-2 — 보정용

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s15] 원문: "같은 해 7. 30. 제기된 심사청구는 그 제기기간이 도과된 이후에 제기된 것으로서 부적법하다고 판단하였다"

**미증명** (no_facts): 심사청구기간 도과(ClaimLate)를 이의신청 결정의 통지를 받은 날부터 세어 증명하려면 그 결정이 재조사결정이 아니라는 사실((w.claim .objection).reinvest = false)이 필요하다(ClaimStartU.decision). 판결문은 "이의신청에 대한 결정서"라고만 하고 결정의 내용(기각 등)을 적지 않았다. 기각 간주(DeemedAt)도 보정기간에 관한 구절이 없어 쓸 수 없다. 나머지(경비원 수령일 1997. 4. 23., 수령권한 위임, 심사청구일 1997. 7. 30.로 98일 경과)는 모두 구절이 있어, 결정이 재조사결정이 아니기만 하면 결론이 나온다는 것을 부분 증명으로 남겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "피고는 원고가 서울에서 거주하고 있을 당시인 1997. 1. 22. 원고에게 이 사건 부과처분 고지서를 주민등록주소지로 등기우편으로 보냈는데" -/
  f1 : w.tax = .national
  /-- [s14] 원문: "원고는 같은 달 25. 이를 송달받았고" -/
  f2 : w.dispNotice = some 19970125
  /-- [s14] 원문: "같은 해 3. 24. 이 사건 부과처분에 대한 이의신청서를 제출하면서" -/
  f3 : (w.claim .objection).made = true
  /-- [s14] 원문: "같은 해 3. 24. 이 사건 부과처분에 대한 이의신청서를 제출하면서" -/
  f4 : (w.claim .objection).filed = some 19970324
  /-- [s14] 원문: "1997. 4. 23. 원고의 주거에 아무도 없어 ○○맨션△동의 관리인인 소외인이 그 결정서를 수령하였고" -/
  f5 : (w.claim .objection).handed = some 19970423
  /-- [s14] 원문: "원고는 1997. 7. 30.에 이르러서야 신청대리인을 통하여 이 사건 부과청구에 대한 심사청구를 제기한 사실" -/
  f6 : (w.claim .review).made = true
  /-- [s14] 원문: "원고는 1997. 7. 30.에 이르러서야 신청대리인을 통하여 이 사건 부과청구에 대한 심사청구를 제기한 사실" -/
  f7 : (w.claim .review).filed = some 19970730

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "원고는 ○○맨션의 경비원인 소외인에게 이 사건 부과처분에 대한 이의신청 결정서의 수령권한을 위임한 것이라고 봄이 상당하여" -/
  a1 : w.agentAuthorized
  /-- [s20] 원문: "법시행령 소정의 '질병이 위중'한 경우라고는 볼 수 없다" -/
  a2 : ¬ w.extensionCause

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : (w.claim .objection).reinvest = false → Unlawful w := by
  intro hr
  refine unlawful_of_notExhausted w (notExhausted_of_late w .review hf.f1 hf.f6
    ⟨19970423, 19970730, hf.f7, .decision .objection _ (by simp [prev, hf.f3]) hr (noticed_handed w hf.f5 ha.a1), ?_⟩)
  apply not_claimWithin_of_gap
  decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispNotice := some 19970125
    claim := fun s => match s with
      | .objection => { made := true, filed := some 19970324, handed := some 19970423 }
      | .review => { made := true, filed := some 19970730 }
      | _ => {}
    agentAuthorized := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨trivial, not_false⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Appeal.Cases.C99Du9346
