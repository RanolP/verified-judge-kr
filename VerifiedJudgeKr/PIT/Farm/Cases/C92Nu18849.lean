import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1993-02-23 선고 92누18849 (특별부가세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-02-23_92누18849.md` (sha256 `228f123df84bdcc9…`).
문장 대장: `docs/farm69/ledger/92누18849.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C92Nu18849

namespace I2

/-!
## 쟁점 92누18849-2 — hold-out(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추었다
[s15] 원문: "위 토지의 양도로 인하여 발생하는 소득에 대하여 특별부가세를 부과하지 않아야 할 것이라는 원심의 판단은 정당한 것으로 수긍이 되고"

이 판결이 스스로 세운 법리로 증명함: contract_date_cit, farm_taxable
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1988.12.26. 법률 제4020호로 개정되기 전의 것) 제59조의3 제1항 제4호" -/
  f1 : w.basis = .cit59
  /-- [s15] 원문: "원고가 1927.7.4. 이 사건 제2토지를 증여받은 후 1985.7.26. 소외 2와 매매계약을 체결할 때까지 농지로 직접 경작하여" -/
  f2 : { tiller := .owner, start := 19270704, stop := 19850726 } ∈ w.spells
  /-- [s15] 원문: "1985.7.26. 소외 2와 매매계약을 체결할 때까지 농지로 직접 경작하여" -/
  f3 : w.tilledAtContract = some true

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  refine ⟨?_, not_excluded_of_basis w (Or.inr hf.f1)⟩
  simp only [Requisite, hf.f1]
  refine ⟨⟨_, hf.f2, ⟨trivial, ?_⟩, by decide⟩, Or.inr (Or.inl ⟨hf.f3, Or.inr (Or.inl hf.f1)⟩), Or.inl ⟨⟨_, hf.f2⟩, Or.inl (by simp [hf.f1])⟩⟩
  simp [HomeOk, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .cit59
    spells := [{ tiller := .owner, start := 19270704, stop := 19850726 }]
    tilledAtContract := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Farm.Cases.C92Nu18849
