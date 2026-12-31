import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 1998-07-24 선고 97누10369 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-07-24_97누10369.md` (sha256 `2b5c2dcebacbf967…`).
문장 대장: `docs/pit39/ledger/97누10369.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C97Nu10369

namespace I1

/-!
## 쟁점 97누10369-1 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다
[s9] 원문: "원심의 이러한 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: principalFirst
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "금 950,000,000원을 대여" -/
  f1 : w.item = Item.loanInterest
  /-- [s9] 원문: "1993. 12. 16. 그 담보 부동산에 대한 경매절차에서 배당받아야 할" -/
  f2 : w.received = some 19931216
  /-- [s9] 원문: "소외인에게 판시와 같이 금 950,000,000원을 대여하였다가" -/
  f3 : w.principal = some 950000000
  /-- [s9] 원문: "원금 950,000,000원＋이자 금 327,808,218원＋비용 금 2,145,070원" -/
  f4 : w.interestClaim = some 327808218
  /-- [s9] 원문: "금 1,223,075,600원만 배당받았을 뿐" -/
  f5 : w.recovered = some 1223075600

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "나머지 채권에 대하여는 채무자인 소외인이 그의 유일한 재산이던 담보 부동산이 경매처분된 후 행방불명되어 이를 회수할 가능성이 없는 사실을 인정하고 나서, 나머지 채권의 회수불능이 객관적으로 명백한 이상" -/
  a1 : w.restUncollectible

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : InterestReduced w := by
  exact ⟨273075600, 327808218, ⟨hf.f1, ha.a1, 950000000, 1223075600, hf.f3, hf.f5, by decide⟩, hf.f4, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.loanInterest
    received := some 19931216
    principal := some 950000000
    interestClaim := some 327808218
    recovered := some 1223075600 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TimingTransfer.Cases.C97Nu10369
