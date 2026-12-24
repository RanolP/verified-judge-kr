import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2019-07-04 선고 2017두38645 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-07-04_2017두38645.md` (sha256 `ba754287a285f1dc…`).
문장 대장: `docs/pit127/ledger/2017두38645.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2017Du38645

namespace I1

/-!
## 쟁점 2017두38645-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s23] 원문: "그에 관한 법인세 본세 징수처분을 위법하다고 보기 어렵다"

이 판결이 스스로 세운 법리로 증명함: rate_typo
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "① 과세표준 ‘59,000,000,000’에" -/
  f1 : w.noticeBase = some 59000000000
  /-- [s19] 원문: "③ 산출세액은 ‘14,750,000,000’입니다" -/
  f2 : w.noticeTax = some 14750000000
  /-- [s19] 원문: "세율은 여전히 ‘0.00%’로 기재되어 있으나" -/
  f3 : w.noticeRate = some 0
  /-- [s19] 원문: "당초 처분은 20%의 세율을 적용하였으나 이는 과소적용한 것이므로 (증액)경정한다는 취지를 명시한" -/
  f4 : w.noticePriorRate = some 20

theorem holding (w : World) (hf : Findings w) : HarmlessRateError w := by
  exact ⟨59000000000, 14750000000, 0, 20, 25, hf.f1, hf.f2, hf.f3, hf.f4, by decide, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noticeBase := some 59000000000
    noticeTax := some 14750000000
    noticeRate := some 0
    noticePriorRate := some 20 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두38645-2 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s39] 원문: "외국법인인 CDL에 최종적으로 귀속된 위 계약금의 25%에 해당하는 금원을 원천징수하여 납부할 의무가 있다"

**미증명** (no_facts): 빠진 사실: 몰취된 계약금을 국내에서 지급했다는 인정. 법리(s30, s33)와 제93조 제11호 (나)목(s28)은 국내에서 지급한 계약금·위약금을 말하는데, 인정사실(s8, s9)은 CDL에 지급했다고만 적고 지급 장소를 적지 않았다. s13의 "국내에서 지급하는 위약금"은 과세관청의 평가다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "외국법인 CDL HOTEL LIMITED" -/
  f1 : w.sellerIsForeignCorp = true
  /-- [s12] 원문: "계약금은 위약벌(Penalty)로 몰취한다(Forfeit)는 취지의 규정이 있었다" -/
  f2 : w.forfeitureClause = true
  /-- [s39] 원문: "약정에 따라 계약금 590억 원이 위약금으로 몰취되었으므로" -/
  f3 : w.depositForfeited = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sellerIsForeignCorp := true
    forfeitureClause := true
    depositForfeited := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Withholding.Cases.C2017Du38645
