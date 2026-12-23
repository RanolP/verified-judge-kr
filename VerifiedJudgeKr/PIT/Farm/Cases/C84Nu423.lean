import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1985-02-13 선고 84누423 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-02-13_84누423.md` (sha256 `69b9e4ed3f8676d9…`).
문장 대장: `docs/farm69/ledger/84누423.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C84Nu423

namespace I1

/-!
## 쟁점 84누423-1 — hold-out(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추었다
[s12] 원문: "등기일자에 불구하고 사실상 8년 이상 이 사건 토지를 자경한 원고에 대하여는 실질과세의 원칙상 이 사건 토지의 양도로 인하여 발생한 양도소득에 대하여는 양도소득세 및 그에 따른 방위세를 부과할 수 없는 것이므로"

이 판결이 스스로 세운 법리로 증명함: actual_acquisition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "의용 소득세법 제5조 6호 (라)목" -/
  f1 : w.basis = .pit5d
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s11] 원문: "1979.12.30 소외 유춘수에게 양도하였는바" -/
  f3 : w.transferDate = some 19791230
  /-- [s11] 원문: "1967.1.1 소외 이 정구로부터 취득하여 계속하여 자경하여 오다가 1979.12.30 소외 유춘수에게 양도하였는바" -/
  f4 : { tiller := .owner, start := 19670101, stop := 19791230 } ∈ w.spells
  /-- [s11] 원문: "계속하여 자경하여 오다가 1979.12.30 소외 유춘수에게 양도하였는바" -/
  f5 : w.tilledAtTransfer = some true

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  have hb : TransferBefore w 19900101 := ⟨_, hf.f3, by decide⟩
  refine ⟨?_, not_excluded_of_before_1990 w hf.f1 hb⟩
  simp only [Requisite, hf.f1]
  refine ⟨years_of_mem w _ hf.f4 ⟨trivial, ?_⟩ (by decide), Or.inl hf.f5, Or.inl ⟨⟨_, hf.f4⟩, Or.inl (by simp [hf.f1])⟩⟩
  simp only [HomeOk, hf.f1]
  refine Or.inl ?_
  simp only [ResidenceOff, VersionOff, hf.f2]
  exact ⟨_, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5d
    transferDate := some 19791230
    tilledAtTransfer := some true
    spells := [{ tiller := .owner, start := 19670101, stop := 19791230 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C84Nu423
