import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 1981-07-28 선고 80누231 (행정처분(부과가치세부과처분)취소)

원문: precedent-kr `세무/대법원/대법원_1981-07-28_80누231.md` (sha256 `f7a956d44d9940d5…`).
문장 대장: `docs/rehab152/ledger/80누231.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C80Nu231

namespace I1

/-!
## 쟁점 80누231-1 — 보정용

법원의 결론: 실권되지 않았다
[s16] 원문: "본건 조세채권의 신고가 회사정리법상 적법히 되어진 것이라고 판단한 원심의 조치는 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "1978. 1. 13자 회사정리절차개시결정에 의하여" -/
  f1 : w.act = .cra
  /-- [s14] 원문: "1978. 1. 13자 회사정리절차개시결정에 의하여" -/
  f2 : w.commence = some 19780113
  /-- [s14] 원문: "앞서 부과한 본건 조세채권을 대구지방법원에 신고하였는바" -/
  f3 : w.tax = true
  /-- [s14] 원문: "피고가 1978. 7. 27과 같은 해 8. 18 두 차례에 걸쳐 앞서 부과한 본건 조세채권을 대구지방법원에 신고하였는바" -/
  f4 : ∃ f, w.filedOn = some f ∧ (f = 19780727 ∨ f = 19780818)
  /-- [s14] 원문: "1979. 9. 18부터 같은 해 12. 3까지 사이에 있었던 제 2 회 관계인집회에서 피고가 신고한 본건 조세채권을 포함한 정리계획안이 심리되고" -/
  f5 : w.hearingEnd = some 19791203
  /-- [s14] 원문: "동 정리계획안이 1980. 1. 21 관할 법원에 의하여 인가된 사실" -/
  f6 : w.confirmed = some true

theorem holding (w : World) (hf : Findings w) : ¬ Forfeited w := by
  obtain ⟨f, hd, hor⟩ := hf.f4
  refine not_forfeited_of_present w (not_absent_of_tax_filed w hf.f3 ?_)
  simp only [NotFiled, hd, hf.f5]
  rcases hor with h | h <;> subst h <;> exact fun hn => hn (Or.inl (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .cra
    commence := some 19780113
    tax := true
    filedOn := some 19780727
    hearingEnd := some 19791203
    confirmed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C80Nu231
