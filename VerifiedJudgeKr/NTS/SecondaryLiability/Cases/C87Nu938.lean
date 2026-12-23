import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1987-12-22 선고 87누938 (제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-12-22_87누938.md` (sha256 `f77fdcd5a6e87108…`).
문장 대장: `docs/nts39/ledger/87누938.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C87Nu938

namespace I1

/-!
## 쟁점 87누938-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s15] 원문: "원고가 과점주주였음을 전제로 한 이 사건 과세처분은 위법하다고 판시하고 있는바, 기록에 비추어 보면 원심의 위와 같은 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "주식이 동 상황명세서나 주주명부에 원고가 위 소외회사의 주식을 취득한 것으로 올라있을 뿐이고" -/
  f1 : w.role = .shareholder
  /-- [s15] 원문: "주식이 동 상황명세서나 주주명부에 원고가 위 소외회사의 주식을 취득한 것으로 올라있을 뿐이고" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → h.status = .registered
  /-- [s15] 원문: "위 소외회사는 현재까지 주권을 발행한 일이 없는 비상장법인으로서" -/
  f3 : w.listing = .unlisted

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "원고가 주주로 주주명부등에 올라있기는 하였으나 그의 의사에 기해 이루어진 것이 아니었고 원고는 그 자신이 주주로 올라있는 사실도알지 못하여 원고가 주주라고 볼 수도 없을 뿐더러" -/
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
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C87Nu938
