import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1984-06-26 선고 83누691 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-06-26_83누691.md` (sha256 `72847704cde9aa53…`).
문장 대장: `docs/farm69/ledger/83누691.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C83Nu691

namespace I1

/-!
## 쟁점 83누691-1 — hold-out(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추었다
[s13] 원문: "원심의 위 조치는 정당하여 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1980.12.13 개정되기전 법) 제5조 제6호(라)목" -/
  f1 : w.basis = .pit5d
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s9] 원문: "1980.9.17 소외 신동아건설주식회사에게 이를 금141,500,000원에 매도하고 같은해 12.8경까지 그 대금 전액을 수령한 사실" -/
  f3 : ∃ t, w.transferDate = some t ∧ 19800917 ≤ t ∧ t ≤ 19801231
  /-- [s9] 원문: "밭벼와 채소 등을 경작하면서 1980년 1기분까지의 농지세를 납부하여 오다가 1980.9.17 소외 신동아건설주식회사에게 이를 금141,500,000원에 매도하고" -/
  f4 : w.tilledAtContract = some true
  /-- [s9] 원문: "같은해 8.3경까지 그 대금 전액을 지급하고 그 시경 위 황창성으로부터 이를 인도받아 밭벼와 채소 등을 경작하면서 1980년 1기분까지의 농지세를 납부하여 오다가 1980.9.17 소외 신동아건설주식회사에게 이를 금141,500,000원에 매도하고" -/
  f5 : { tiller := .owner, start := 19720803, stop := 19800917 } ∈ w.spells
  /-- [s9] 원문: "1980년 1기분까지의 농지세를 납부하여 오다가" -/
  f6 : w.farmTaxPaid = true

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  obtain ⟨t, ht, h1, h2⟩ := hf.f3
  have hb : TransferBefore w 19900101 := ⟨t, ht, Nat.lt_of_le_of_lt h2 (by decide)⟩
  refine ⟨?_, not_excluded_of_before_1990 w hf.f1 hb⟩
  simp only [Requisite, hf.f1]
  refine ⟨years_of_mem w _ hf.f5 ⟨trivial, ?_⟩ (by decide), Or.inr (Or.inl ⟨hf.f4, Or.inl hf.f1⟩), Or.inr hf.f6⟩
  simp only [HomeOk, hf.f1]
  refine Or.inl ?_
  simp only [ResidenceOff, VersionOff, hf.f2]
  exact ⟨t, ht, Nat.lt_of_le_of_lt h2 (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5d
    transferDate := some 19800917
    tilledAtContract := some true
    farmTaxPaid := true
    spells := [{ tiller := .owner, start := 19720803, stop := 19800917 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C83Nu691
