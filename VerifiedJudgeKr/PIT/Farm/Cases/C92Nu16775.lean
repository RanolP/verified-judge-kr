import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1993-06-08 선고 92누16775 (방위세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-06-08_92누16775.md` (sha256 `77588cdcba7adbaa…`).
문장 대장: `docs/farm69/ledger/92누16775.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C92Nu16775

namespace I1

/-!
## 쟁점 92누16775-1 — hold-out(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추었다
[s8] 원문: "이와 같은 취지의 원심판단도 정당하며"

이 판결이 스스로 세운 법리로 증명함: actual_acquisition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법 (1988.12.26. 법률 제4019호로 개정되기 전의 것) 제5조 제6호(라)목" -/
  f1 : w.basis = .pit5d
  /-- [s8] 원문: "1988. 7. 26. 소외 한국토지개발공사에게 수용에 의하여 양도할 때까지" -/
  f2 : w.transferDate = some 19880726
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeBefore = none
  /-- [s8] 원문: "원고는 이 사건 토지를 1973. 9. 13. 사실상 취득하여 1988. 7. 26. 양도할 때까지 8년 이상 계속하여 과수원으로 경작하여 왔고" -/
  f4 : { tiller := .owner, start := 19730913, stop := 19880726 } ∈ w.spells
  /-- [s8] 원문: "양도할 때까지 계속 위 토지를 경작하여 왔던 사실" -/
  f5 : w.tilledAtTransfer = some true

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  refine ⟨?_, not_excluded_of_before_1990 w hf.f1 ⟨_, hf.f2, by decide⟩⟩
  simp only [Requisite, hf.f1]
  refine ⟨years_of_mem w _ hf.f4 ⟨trivial, ?_⟩ (by decide), Or.inl hf.f5, Or.inl ⟨⟨_, hf.f4⟩, Or.inl (by simp [hf.f1])⟩⟩
  simp only [HomeOk, hf.f1]
  refine Or.inl ?_
  simp only [ResidenceOff, VersionOff, hf.f3]
  exact ⟨_, hf.f2, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5d
    transferDate := some 19880726
    spells := [{ tiller := .owner, start := 19730913, stop := 19880726 }]
    tilledAtTransfer := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C92Nu16775
