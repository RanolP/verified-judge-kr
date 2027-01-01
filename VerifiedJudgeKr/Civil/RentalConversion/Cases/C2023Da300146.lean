import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2024-04-25 선고 2023다300146 (소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_2024-04-25_2023다300146.md` (sha256 `dc90f3587684dc61…`).
문장 대장: `docs/rent21/ledger/2023다300146.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2023Da300146

namespace I1

/-!
## 쟁점 2023다300146-1 — 보정용

법원의 결론: 우선 분양전환 대상자다
[s19] 원문: "우선 분양전환 대상자에 해당한다"

이 판결이 스스로 세운 법리로 증명함: entry_standard
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "이 사건 아파트는 원고에게 우선 분양전환이 이루어지지 않은 채 피고가 소유하고 있으므로" -/
  f1 : w.basis = some .pending2021
  /-- [s15] 원문: "공공주택사업자가 아닌 자가 건설한 공공건설임대주택으로서" -/
  f2 : w.publicBuilt = some true
  /-- [s19] 원문: "선착순의 방법으로 입주자로 선정되어" -/
  f3 : w.route = some .firstCome
  /-- [s19] 원문: "선착순의 방법으로 입주자로 선정되어 분양전환 당시까지 이 사건 아파트에 거주한 원고" -/
  f4 : w.resided = some true
  /-- [s18] 원문: "분양전환 당시 임차인 본인만 무주택 요건을 충족하면 우선 분양전환 자격을 얻을 수 있도록 정하였고" -/
  f5 : w.entryStandard = some .tenantOnly
  /-- [s19] 원문: "원고는 주택을 소유하고 있지 않으므로" -/
  f6 : w.tenantOwnsAtConv = some false

theorem holding (w : World) (hf : Findings w) : w.conversionPurpose = some true → Eligible w := by
  intro hp
  refine ⟨hf.f2, Or.inr ⟨fun _ => hp, Or.inl ⟨.pub2021, by simp [Governs, basisLaw, hf.f1], by simp [TenancyOk, hf.f3], by simp [HouseholderReq], ?_⟩⟩⟩
  exact Or.inr (Or.inr ⟨hf.f3, hf.f4, Or.inl ⟨hf.f5, hf.f6⟩⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .pending2021
    publicBuilt := some true
    route := some .firstCome
    resided := some true
    entryStandard := some .tenantOnly
    tenantOwnsAtConv := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2023다300146-2 — 보정용

법원의 결론: 그 법이 적용된다
[s17] 원문: "「공공주택 특별법」 제50조의3 제1항 제1호 (라)목이 적용된다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "이 사건 아파트는 원고에게 우선 분양전환이 이루어지지 않은 채 피고가 소유하고 있으므로" -/
  f1 : w.basis = some .pending2021

theorem holding (w : World) (hf : Findings w) : Governs w .pub2021 := by
  simp [Governs, basisLaw, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .pending2021 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2023Da300146
