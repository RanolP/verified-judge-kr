import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1991-05-24 선고 91누1806 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-05-24_91누1806.md` (sha256 `41530cc72883bfb1…`).
문장 대장: `docs/farm69/ledger/91누1806.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C91Nu1806

namespace I1

/-!
## 쟁점 91누1806-1 — hold-out(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추었다
[s11] 원문: "이는 정당하고 소론과 같은 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: hired_labor, swap_no_residence, swap_tilling
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "소득세법 제5조 제6호 (차)목" -/
  f1 : w.basis = .pit5swap
  /-- [m1] 원문: "구 소득세법시행령(1988.12.31. 대통령령 제12564호로 개정되기 전의 것) 제14조 제7항" -/
  f2 : w.decreeBefore = some 12564
  /-- [s11] 원문: "1988.5.17. 경기 화성군 (주소 2 생략) 답 3,065 평방미터를 취득한 다음 이를 자경하면서 그 취득일로부터 1년 이내인 같은 해 6.30. 이 사건 토지를 양도한 사실" -/
  f3 : w.transferDate = some 19880630
  /-- [s11] 원문: "1988.5.17. 경기 화성군 (주소 2 생략) 답 3,065 평방미터를 취득한 다음" -/
  f4 : w.newAcquired = some 19880517
  /-- [s11] 원문: "경기 광주군 (주소 1 생략) 답 1,643평방미터(이 사건 토지)" -/
  f5 : w.oldArea = some 1643
  /-- [s11] 원문: "경기 화성군 (주소 2 생략) 답 3,065 평방미터를 취득한 다음" -/
  f6 : w.newArea = some 3065
  /-- [s11] 원문: "(이 사건 토지)를 취득하여 자경하여 오던 중 경작농지의 확장 등 경작상의 필요에 의하여 1988.5.17. 경기 화성군 (주소 2 생략) 답 3,065 평방미터를 취득한 다음 이를 자경하면서 그 취득일로부터 1년 이내인 같은 해 6.30. 이 사건 토지를 양도한 사실" -/
  f7 : w.tilledAtTransfer = some true
  /-- [s11] 원문: "원고가 1986.8.1. 경기 광주군 (주소 1 생략) 답 1,643평방미터(이 사건 토지)를 취득하여 자경하여 오던 중 경작농지의 확장 등 경작상의 필요에 의하여 1988.5.17. 경기 화성군 (주소 2 생략) 답 3,065 평방미터를 취득한 다음 이를 자경하면서 그 취득일로부터 1년 이내인 같은 해 6.30. 이 사건 토지를 양도한 사실" -/
  f8 : ∃ s, s ∈ w.spells ∧ (s.tiller = .owner ∨ s.tiller = .hired) ∧ s.start = 19860801 ∧ s.stop = 19880630
  /-- [s11] 원문: "답 3,065 평방미터를 취득한 다음 이를 자경하면서" -/
  f9 : w.newTilled = some true
  /-- [s11] 원문: "취득하여 자경하여 오던 중 경작농지의 확장 등 경작상의 필요에 의하여" -/
  f10 : w.boughtToResell ≠ some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "경작농지의 확장 등 경작상의 필요에 의하여" -/
  a1 : w.farmingNeed
  /-- [s11] 원문: "경작농지의 확장 등 경작상의 필요에 의하여 1988.5.17. 경기 화성군 (주소 2 생략) 답 3,065 평방미터를 취득한 다음 이를 자경하면서" -/
  a2 : w.intendsToTill
  /-- [s11] 원문: "취득하여 자경하여 오던 중" -/
  a3 : w.ownAccount

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Exempt w := by
  obtain ⟨s, hm, ht, h1, h2⟩ := hf.f8
  refine ⟨?_, not_excluded_of_basis w (Or.inl hf.f1)⟩
  simp only [Requisite, hf.f1]
  refine ⟨?_, ⟨ha.a1, hf.f10⟩, ⟨19880630, 19880517, hf.f3, hf.f4, Or.inr ⟨by decide, by decide⟩⟩, Or.inl ⟨1643, 3065, hf.f5, hf.f6, by decide⟩, Or.inl hf.f7, ⟨s, hm, ⟨?_, ?_⟩, 19880630, hf.f3, by rw [h1]; decide, by rw [h2]; decide⟩, hf.f9, ha.a2⟩
  · simp [SwapVersion, VersionOff, hf.f2]
  · rcases ht with ht | ht <;> rw [ht]
    · trivial
    · exact ⟨Or.inr hf.f1, ha.a3⟩
  · simp [HomeOk, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5swap
    decreeBefore := some 12564
    transferDate := some 19880630
    newAcquired := some 19880517
    oldArea := some 1643
    newArea := some 3065
    tilledAtTransfer := some true
    newTilled := some true
    spells := [{ tiller := .owner, start := 19860801, stop := 19880630 }]
    farmingNeed := True
    intendsToTill := True
    ownAccount := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C91Nu1806
