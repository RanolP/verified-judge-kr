import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 2001-06-12 선고 99두8930 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-06-12_99두8930.md` (sha256 `7aa223ea3e2c1d44…`).
문장 대장: `docs/nts55/ledger/99두8930.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C99Du8930

namespace I1

/-!
## 쟁점 99두8930-1 — 보정용

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s11] 원문: "이 사건 소득세 및 방위세 징수처분에 대하여 적법한 전심절차를 거치지 아니하였다고 본 원심 판단은 앞서 본 법리에 따른 것으로서 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 소득세 및 방위세 징수처분에 대하여는 심사청구를 하지 아니한 채" -/
  f1 : w.tax = .national
  /-- [s11] 원문: "이 사건 소득세 및 방위세 징수처분에 대하여는 심사청구를 하지 아니한 채" -/
  f2 : (w.claim .review).made = false
  /-- [s11] 원문: "바로 같은 해 12월 11일 심판청구를 하였음이 명백하므로" -/
  f3 : (w.claim .tribunal).made = true
  /-- [s11] 원문: "바로 같은 해 12월 11일 심판청구를 하였음이 명백하므로" -/
  f4 : (w.claim .tribunal).filed = some 19921211

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "거기에 상고이유의 주장과 같은 전심절차의 요부에 관한 법리오해가 있다고 할 수 없다" -/
  a1 : ¬ Excused w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Unlawful w ∧ ¬ Excused w := by
  refine ⟨?_, ?_⟩
  · exact Or.inl (Or.inl ⟨Or.inl hf.f1,
      Or.inl ⟨hf.f1, Or.inr ⟨Or.inl ⟨19921211, hf.f4, by decide⟩, Or.inl hf.f2⟩⟩⟩)
  · exact ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := fun s => match s with
      | .tribunal => { made := true, filed := some 19921211 }
      | _ => {} }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨fun h => by
    cases h with
    | general hp _ _ => exact absurd hp (by decide)
    | superseding hs _ _ => exact absurd hs (by decide)⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C99Du8930
