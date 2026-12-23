import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1990-10-30 선고 90누4082 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-10-30_90누4082.md` (sha256 `0091ec64f2b8cad8…`).
문장 대장: `docs/farm69/ledger/90누4082.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C90Nu4082

namespace I1

/-!
## 쟁점 90누4082-1 — hold-out(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추었다
[s9] 원문: "원심의 이러한 사실인정과 판단은 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: actual_acquisition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1988.12.26. 법률 제4019호로 개정되기 전의 것) 제5조 제6호 (라)목" -/
  f1 : w.basis = .pit5d
  /-- [m1] 원문: "같은법시행령(1988.12.31. 대통령령 제12564호로 개정되기 전의 것) 제14조 제3항" -/
  f2 : w.decreeBefore = some 12564
  /-- [s9] 원문: "1988.3.2. 그 명의로 소유권이전등기를 넘겨준 사실" -/
  f3 : w.transferDate = some 19880302
  /-- [s9] 원문: "원고는 이 사건 토지의 그의 아버지로부터 1975년 봄경 증여받아 경작해 오다가 1980.4.2.자로 원고 명의의 소유권이전등기를 마친 후 농지인 상태로 1987.11.초경 소외인에게 이를 매도하고" -/
  f4 : { tiller := .owner, start := 19750531, stop := 19871100 } ∈ w.spells
  /-- [s9] 원문: "농지인 상태로 1987.11.초경 소외인에게 이를 매도하고" -/
  f5 : w.tilledAtContract = some true

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  refine ⟨?_, not_excluded_of_before_1990 w hf.f1 ⟨_, hf.f3, by decide⟩⟩
  simp only [Requisite, hf.f1]
  refine ⟨years_of_mem w _ hf.f4 ⟨trivial, ?_⟩ (by decide), Or.inr (Or.inl ⟨hf.f5, Or.inl hf.f1⟩), Or.inl ⟨⟨_, hf.f4⟩, Or.inl (by simp [hf.f1])⟩⟩
  simp [HomeOk, hf.f1, ResidenceOff, VersionOff, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5d
    decreeBefore := some 12564
    transferDate := some 19880302
    tilledAtContract := some true
    spells := [{ tiller := .owner, start := 19750531, stop := 19871100 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C90Nu4082
