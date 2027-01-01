import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2023-02-23 선고 2020다265143 (소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_2023-02-23_2020다265143.md` (sha256 `1eaaf169829d9159…`).
문장 대장: `docs/rent21/ledger/2020다265143.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2020Da265143

namespace I1

/-!
## 쟁점 2020다265143-1 — 검증용(사후 검증)

법원의 결론: 우선 분양전환 대상자가 아니다
[s23] 원문: "따라서 원고는 이 사건 아파트의 우선 분양전환 대상자가 될 수 없고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "공공건설임대주택인 이 사건 아파트" -/
  f1 : w.publicBuilt = some true
  /-- [s8] 원문: "원고는 이전기관 특별공급 방침에 따라 제2순위 청약 세대로 입주자로 선정되어" -/
  f2 : w.route = some .recruited
  /-- [s12] 원문: "원고는 이 사건 아파트에 입주 당시 다른 아파트를 소유하고 있었다" -/
  f3 : w.ownedAtStart = some true
  /-- [s22] 원문: "이 사건 아파트에 입주 당시는 물론 그 이후에도 주택을 소유하고 있었으므로" -/
  f4 : w.ownedBetween = some true
  /-- [s22] 원문: "구 임대주택법 제21조 제1항이 정한 분양전환 요건을 충족하지 못하였다" -/
  f5 : w.basis = some (.cited .act2008)
  /-- [s15] 원문: "원고와 같이 입주자모집공고 당시 1세대 1주택을 소유하고 있는 이전기관 특별공급 제2순위 입주자격을 갖춘 자들" -/
  f6 : w.entityTenant = some false

theorem holding (w : World) (hf : Findings w) : Governs w .act2008 ∧ ¬ HomelessTrack w ∧ ¬ OtherTrack w := by
  have hg : Governs w .act2008 := by simp [Governs, basisLaw, hf.f5]
  exact ⟨hg, not_track_of_startOwned w hf.f2 (by decide) (fun h => nomatch h) hf.f3, not_other_of_person w hg hf.f6⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true,
    route := some .recruited,
    ownedAtStart := some true,
    ownedBetween := some true
    basis := some (.cited .act2008)
    entityTenant := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020다265143-2 — 검증용(사후 검증)

법원의 결론: 조문과 다른 자격 약정은 효력이 없고 조문의 요건을 내세워도 신의칙에 반하지 않는다
[s23] 원문: "피고가 임대차계약의 내용과 달리 구 임대주택법 제21조 제1항을 근거로 우선 분양전환의 요건을 주장하더라도 신의성실의 원칙에 반하는 것이라고 볼 수는 없다"

이 판결이 스스로 세운 법리로 증명함: agreement_ineffective
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "공공건설임대주택인 이 사건 아파트" -/
  f1 : w.publicBuilt = some true
  /-- [s22] 원문: "구 임대주택법 제21조 제1항이 정한 분양전환 요건을 충족하지 못하였다" -/
  f2 : w.basis = some (.cited .act2008)
  /-- [s15] 원문: "분양전환 당시까지 거주한 무주택자인 임차인에 해당하는 경우 우선 분양전환 자격을 얻을 수 있도록 정하였다" -/
  f3 : w.agreedStandard = some true
  /-- [s17] 원문: "제21조 제1항 위반을 이유로 그 이행을 거절하는 것" -/
  f4 : w.invokesStatute = some true

theorem holding (w : World) (hf : Findings w) : AgreementYields w := by
  exact ⟨by simp [Governs, basisLaw, hf.f2], hf.f3, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    basis := some (.cited .act2008)
    agreedStandard := some true
    invokesStatute := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2020Da265143
