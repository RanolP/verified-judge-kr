import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 2010-02-25 선고 2009두7578 (부가가치세가산금부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-02-25_2009두7578.md` (sha256 `99eeb6749d7a6d2f…`).
문장 대장: `docs/nts39/ledger/2009두7578.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C2009Du7578

namespace I1

/-!
## 쟁점 2009두7578-1 — 보정용

법원의 결론: 제2차 납세의무를 지지 않는다
[s59] 원문: "법 제39조 제1항 제2호 (가)목의 제2차 납세의무자에 해당하지 아니한다고 봄이 상당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국세기본법(2006. 12. 30. 법률 제8139호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 8139
  /-- [s33] 원문: "조카인 원고들을 주주 겸 감사와 이사로" -/
  f2 : w.role = .shareholder
  /-- [s33] 원문: "조카인 원고들을 주주 겸 감사와 이사로" -/
  f3 : ∀ h, h ∈ w.holders → h.rel = .self → h.status = .registered

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s56] 원문: "원고들은 위 주식의 실제 소유자가 아닌 단지 주주명의만 대여한 형식상의 주주에 불과할 뿐만 아니라" -/
  a1 : ∀ h, h ∈ w.holders → h.rel = .self → w.nominal h
  /-- [s58] 원문: "원고들로서는 위 주식에 대한 권리를 실질적으로 행사할 여지도 없었다고 할 것이어서" -/
  a2 : ¬ w.exercises

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  exact not_obligor_of_not_majority w (by simp [hf.f2]) (not_majority_of_no_self w (fun x hx hs => ⟨hf.f3 x hx hs, ha.a1 x hx hs⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8139
    role := .shareholder
    holders := [{ rel := .self, bp := 0, status := .registered }]
    nominal := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C2009Du7578
