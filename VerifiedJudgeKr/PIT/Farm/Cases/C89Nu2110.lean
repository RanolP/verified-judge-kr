import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1990-06-12 선고 89누2110 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-06-12_89누2110.md` (sha256 `2aa9a4e1b703d8a9…`).
문장 대장: `docs/farm69/ledger/89누2110.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C89Nu2110

namespace I1

/-!
## 쟁점 89누2110-1 — hold-out(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추었다
[s8] 원문: "기록에 비추어 살펴 보면 원심의 위와 같은 사실인정 및 판단은 이를 수긍할 수 있으며"

이 판결이 스스로 세운 법리로 증명함: actual_use
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "소득세법 제5조 제6호 (라)목" -/
  f1 : w.basis = .pit5d
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s8] 원문: "1987.2.27. 이를 양도할 때까지" -/
  f3 : w.transferDate = some 19870227
  /-- [s8] 원문: "원고는 1967.7.13.대구 서구 (주소 생략) 답 2,764평방미터를 취득 경작하던 중 1977.12.27. 대구시의 구획정리사업으로 인하여 이 사건 토지로 환지되면서 지목이 대지로 변경되었으나 원고는 그 후에도 이 사건 토지를 경작하여 1987.2.27. 이를 양도할 때까지 밭농사를 하여 왔으며" -/
  f4 : { tiller := .owner, start := 19670713, stop := 19870227 } ∈ w.spells
  /-- [s8] 원문: "원고는 그 후에도 이 사건 토지를 경작하여 1987.2.27. 이를 양도할 때까지 밭농사를 하여 왔으며" -/
  f5 : w.tilledAtTransfer = some true
  /-- [s8] 원문: "1984년까지는 이 사건 토지에 대하여 농지세가 부과된 사실" -/
  f6 : w.farmTaxPaid = true

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  refine ⟨?_, not_excluded_of_before_1990 w hf.f1 ⟨_, hf.f3, by decide⟩⟩
  simp only [Requisite, hf.f1]
  refine ⟨years_of_mem w _ hf.f4 ⟨trivial, ?_⟩ (by decide), Or.inl hf.f5, Or.inr hf.f6⟩
  simp only [HomeOk, hf.f1]
  exact Or.inl (by simp only [ResidenceOff, VersionOff, hf.f2]; exact ⟨_, hf.f3, by decide⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5d
    transferDate := some 19870227
    tilledAtTransfer := some true
    farmTaxPaid := true
    spells := [{ tiller := .owner, start := 19670713, stop := 19870227 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C89Nu2110
