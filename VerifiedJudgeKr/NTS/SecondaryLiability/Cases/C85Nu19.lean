import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1985-12-10 선고 85누19 (제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-12-10_85누19.md` (sha256 `dfecfff876bfd3b9…`).
문장 대장: `docs/nts39/ledger/85누19.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C85Nu19

namespace I1

/-!
## 쟁점 85누19-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s9] 원문: "원고들이 국세기본법 제39조 제2호 소정의 과점주주라고 보기는 어렵다 하여 피고의 이 사건 부과처분을 취소하였는바, 기록에 비추어 보면 원심의 위 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고 2가 8,000주, 동 소외인의 매형인 원고 1이 7,000주를 각 소유하고 있는 것으로 등재되어 있고" -/
  f1 : w.role = .shareholder
  /-- [s9] 원문: "회사의 주주명부상으로는 그 발행주식 총 70,000주 중 소외 회사 대표이사인 위 소외 1이 30,000주, 동 소외인의 친형인 원고 2가 8,000주, 동 소외인의 매형인 원고 1이 7,000주를 각 소유하고 있는 것으로 등재되어 있고" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → h.status = .registered

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "소외 회사는 주식소유의 면이나 경영면에 있어서 위 소외 1의 1인 회사이고, 원고들은 전기공들로 해외에 취업하여 장기근무하는 등 여러 회사를 전전하며 근무하는 자들로서 소외 회사에 출자하거나 주주로서 주주권을 행사하여 주주총회에 참석 내지 배당을 받은 일이 없음은 물론 경영에 참여한 바가 없다는 사실을 인정" -/
  a1 : ∀ h, h ∈ w.holders → h.rel = .self → w.nominal h

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  exact not_obligor_of_not_majority w (by simp [hf.f1]) (not_majority_of_no_self w (fun x hx hs => ⟨hf.f2 x hx hs, ha.a1 x hx hs⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 0, status := .registered }]
    nominal := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C85Nu19
