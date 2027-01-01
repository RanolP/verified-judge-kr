import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2025-07-18 선고 2023두61370 (부당징계구제재심판정취소[승무정지의 징계처분이 단체협약 위반인지 및 징계절차가 공정대표의무에 위배되어 중대한 하자가 있는지 문제된 사건])

원문: precedent-kr `일반행정/대법원/대법원_2025-07-18_2023두61370.md` (sha256 `b566299c7b8d40e3…`).
문장 대장: `docs/cba32/ledger/2023두61370.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2023Du61370

namespace I1

/-!
## 쟁점 2023두61370-1 — 검증용(사후 검증)

법원의 결론: 공정대표의무를 위반했다
[s82] 원문: "합리적 이유 없이 차별한 것으로 공정대표의무에 위배된다"

**미증명** (other): 순환: 다르게 대한 데에 합리적 이유가 있는지(justified)가 바로 다툰 점이고, 법원의 "합리적 이유 없이 차별" 판단을 전제로 받으면 결론을 되풀이하게 된다. 대법원은 노사 동수 징계위원회의 근로자 측 위원을 교섭대표노동조합 조합원만으로 채우면 특별한 사정이 없는 한 합리적 이유 없는 차별이라는 법리(s66-s73)를 세웠으나 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s82] 원문: "소수노동조합인 이 사건 노동조합" -/
  f1 : w.participated = some true
  /-- [s78] 원문: "소외 1 노동조합의 대표자가 위촉한 그 소속 조합원 3인을 이 사건 상벌위원회의 근로자 측 위원으로 선정하여" -/
  f2 : w.treatment = some .other
  /-- [s78] 원문: "참가인은 소외 1 노동조합에만 근로자 측 위원을 위촉해 달라고 요청한 후" -/
  f3 : w.differed = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.participated = some true ∧ w.differed = some true := by
  exact ⟨hf.f1, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    participated := some true
    treatment := some .other
    differed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2023두61370-2 — 검증용(사후 검증)

법원의 결론: 단체협약의 방식과 체결권한 요건을 갖췄다
[s76] 원문: "이는 단체협약에 해당한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "참가인이 2019. 6. 28. 소외 1 노동조합과 체결한 단체협약" -/
  f1 : w.concludedOn = some 20190628
  /-- [s76] 원문: "서면으로 작성되어" -/
  f2 : w.written = some true
  /-- [s76] 원문: "참가인과 교섭대표노동조합인 소외 1 노동조합의 각 대표자가 그에 날인하였으므로" -/
  f3 : w.unionSign = some .sealOnly
  /-- [s76] 원문: "참가인과 교섭대표노동조합인 소외 1 노동조합의 각 대표자가 그에 날인하였으므로" -/
  f4 : w.employerSign = some .sealOnly
  /-- [s76] 원문: "참가인과 교섭대표노동조합인 소외 1 노동조합의 각 대표자가 그에 날인하였으므로" -/
  f5 : w.unionSigner = some .representative
  /-- [s76] 원문: "참가인과 교섭대표노동조합인 소외 1 노동조합의 각 대표자가 그에 날인하였으므로" -/
  f6 : w.employerSigner = some .representative
  /-- [s20] 원문: "참가인과 소외 1 노동조합은 이 사건 단체협약 체결 당시 상벌위원회규정도 함께 체결하였는데" -/
  f7 : w.forum = some .withAgreement
  /-- [s76] 원문: "상벌의 심의, 결정 등에 관하여 정한 것으로" -/
  f8 : w.clause = some .discipline

theorem holding (w : World) (hf : Findings w) : IsCba w := by
  exact ⟨⟨_, hf.f8⟩, ⟨hf.f2,
    ⟨_, hf.f3, Or.inr (Or.inr (Or.inr ⟨Or.inr rfl, _, hf.f1, by decide⟩))⟩,
    ⟨_, hf.f4, Or.inr (Or.inr (Or.inr ⟨Or.inr rfl, _, hf.f1, by decide⟩))⟩,
    ⟨_, hf.f5, Or.inl rfl⟩, ⟨_, hf.f6, Or.inl rfl⟩⟩, Or.inl hf.f7⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    concludedOn := some 20190628
    written := some true
    unionSign := some .sealOnly
    employerSign := some .sealOnly
    unionSigner := some .representative
    employerSigner := some .representative
    forum := some .withAgreement
    clause := some .discipline }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.CollectiveAgreement.Cases.C2023Du61370
