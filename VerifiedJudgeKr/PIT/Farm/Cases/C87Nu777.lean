import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1987-11-10 선고 87누777 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-11-10_87누777.md` (sha256 `c4e41ea6498795af…`).
문장 대장: `docs/farm69/ledger/87누777.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C87Nu777

namespace I1

/-!
## 쟁점 87누777-1 — hold-out(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추었다
[s14] 원문: "이 사건토지를 원고가 8년 이상 자경한 농지로 인정하였다하여 이를 위법하다고 할 수는 없는 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "소득세법 제5조 6호(라)목" -/
  f1 : w.basis = .pit5d
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s9] 원문: "이 사건 양도당시인 1981.5. 경" -/
  f3 : w.transferDate = some 19810500
  /-- [s9] 원문: "원고는 원래 임야이던 이 사건 토지를 소외 조병천으로 부터 매수하여 1972.10.31 원고명의로 소유권이전등기를 경료하고 동 토지를 포도밭으로 개간한 후 개간이 완료된 1973.4. 경부터 이 사건 양도당시인 1981.5. 경까지 동 토지를 8년 이상 계속하여 경작해 온사실" -/
  f4 : { tiller := .owner, start := 19730430, stop := 19810500 } ∈ w.spells
  /-- [s9] 원문: "이 사건 양도당시인 1981.5. 경까지 동 토지를 8년 이상 계속하여 경작해 온사실" -/
  f5 : w.tilledAtTransfer = some true

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  refine ⟨?_, not_excluded_of_before_1990 w hf.f1 ⟨_, hf.f3, by decide⟩⟩
  simp only [Requisite, hf.f1]
  refine ⟨years_of_mem w _ hf.f4 ⟨trivial, ?_⟩ (by decide), Or.inl hf.f5, Or.inl ⟨⟨_, hf.f4⟩, Or.inl (by simp [hf.f1])⟩⟩
  simp only [HomeOk, hf.f1]
  exact Or.inl (by simp only [ResidenceOff, VersionOff, hf.f2]; exact ⟨_, hf.f3, by decide⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5d
    transferDate := some 19810500
    tilledAtTransfer := some true
    spells := [{ tiller := .owner, start := 19730430, stop := 19810500 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C87Nu777
