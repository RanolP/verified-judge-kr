import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1990-12-26 선고 90누4662 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-12-26_90누4662.md` (sha256 `280ff17f13b4bd8a…`).
문장 대장: `docs/farm69/ledger/90누4662.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C90Nu4662

namespace I1

/-!
## 쟁점 90누4662-1 — hold-out(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추었다
[s9] 원문: "원심의 사실인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: contract_date_pit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1988.12.26. 법률 제4019호로 개정되기 전의 것) 제5조 제6호 (라)목" -/
  f1 : w.basis = .pit5d
  /-- [m1] 원문: "구 소득세법시행령 (1988.12.31. 대통령령 제12564호로 개정되기 전의 것) 제14조 제3항" -/
  f2 : w.decreeBefore = some 12564
  /-- [s9] 원문: "사실상 답으로서 원고가 1973.4.17.경 취득하여 원판시 매매계약체결일인 1987.11.13.까지 계속하여 벼농사를 지어 왔는데" -/
  f3 : { tiller := .owner, start := 19730417, stop := 19871113 } ∈ w.spells
  /-- [s9] 원문: "원판시 매매계약체결일인 1987.11.13.까지 계속하여 벼농사를 지어 왔는데" -/
  f4 : w.tilledAtContract = some true

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  refine ⟨?_, not_excluded_of_decree w hf.f1 ⟨_, hf.f2, by decide⟩⟩
  simp only [Requisite, hf.f1]
  refine ⟨years_of_mem w _ hf.f3 ⟨trivial, ?_⟩ (by decide), Or.inr (Or.inl ⟨hf.f4, Or.inl hf.f1⟩), Or.inl ⟨⟨_, hf.f3⟩, Or.inl (by simp [hf.f1])⟩⟩
  simp [HomeOk, hf.f1, ResidenceOff, VersionOff, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5d
    decreeBefore := some 12564
    tilledAtContract := some true
    spells := [{ tiller := .owner, start := 19730417, stop := 19871113 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C90Nu4662
