import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2019-04-11 선고 2015다254507 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2019-04-11_2015다254507.md` (sha256 `760e0f544504a2cb…`).
문장 대장: `docs/lease3/ledger/2015다254507.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2015Da254507

namespace I1

/-!
## 쟁점 2015다254507-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s74] 원문: "주택임대차법 제3조 제1항에서 정한 대항요건을 갖추었다고 보아야 한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s69] 원문: "소유자인 소외인으로부터 이 사건 주택을 임대차보증금 25,000,000원으로 정하여 임차한 다음" -/
  f1 : w.leased = true
  /-- [s69] 원문: "이 사건 주택을 임대차보증금 25,000,000원으로 정하여 임차한 다음" -/
  f2 : w.premises = .dwelling
  /-- [s69] 원문: "소유자인 소외인으로부터" -/
  f3 : w.lessor = .owner
  /-- [s69] 원문: "임대차보증금 25,000,000원" -/
  f4 : w.deposit = some 25000000
  /-- [s70] 원문: "피고는 2013. 9. 30. 이 사건 주택을 인도받은 다음" -/
  f5 : w.delivered = some 20130930
  /-- [s69] 원문: "2013. 9. 30. 임대차계약서에 확정일자를 받았다" -/
  f6 : w.fixedDate = some 20130930
  /-- [s68] 원문: "근저당권자 원고, 채권최고액 95,500,119원으로 정한 근저당권설정등기를 마쳤다" -/
  f7 : w.rival = .secured
  /-- [s68] 원문: "원고는 2012. 11. 21. 이 사건 주택에 관하여 채무자 소외인, 근저당권자 원고, 채권최고액 95,500,119원으로 정한 근저당권설정등기를 마쳤다" -/
  f8 : w.rivalDate = some 20121121

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s73] 원문: "그 거소이전신고를 한 때에 전입신고가 된 것으로 보아 주택임대차법 제3조 제1항에서 대항요건으로 정하는 주민등록과 같은 법적 효과가 인정된다" -/
  a1 : ∃ y : Nat, w.registered = some y

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Perfected w := by
  obtain ⟨y, hy⟩ := ha.a1
  exact ⟨max 20130930 y, 20130930, y, hf.f5, hy, by omega, by omega⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lessor := .owner
    deposit := some 25000000
    delivered := some 20130930
    registered := some 20130930
    fixedDate := some 20130930
    rival := .secured
    rivalDate := some 20121121 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2015Da254507
