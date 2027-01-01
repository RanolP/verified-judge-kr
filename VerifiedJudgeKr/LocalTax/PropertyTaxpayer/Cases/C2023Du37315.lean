import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 2023-08-18 선고 2023두37315 (재산세부과처분등취소청구)

원문: precedent-kr `세무/대법원/대법원_2023-08-18_2023두37315.md` (sha256 `bc74d7e08219fe0c…`).
원심: 광주고등법원 2023-02-09 선고 2022누11490, precedent-kr `세무/하급심/광주고등법원_2023-02-09_2022누11490.md` (sha256 `114373bb6c32c6dc…`).
문장 대장: `docs/prop107/ledger/2023두37315.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C2023Du37315

namespace I1

/-!
## 쟁점 2023두37315-1 — 검증용(사후 검증)

법원의 결론: 지목된 사람이 납세의무자다(파기환송은 그 방향)
[s20] 원문: "원심의 판단에 상고이유 주장과 같이 실질과세원칙"

이 판결이 스스로 세운 법리로 증명함: reclaimed_land_owner
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "[1] 지방세법 제107조 제1항" -/
  f1 : 20110101 ≤ w.taxDate
  /-- [원심 광주고등법원 2023-02-09 선고 2022누11490 · a37] 원문: "원고는 이 사건 토지에 관하여 사업시행자로서 소유권보존등기를 마치거나"
  상급심이 수긍함: [s20] "원심판결 이유를 관련 규정과 법리 및 기록에 비추어 살펴보면, 원심의 판단에 상고이유 주장과 같이 실질과세원칙, 농어촌정비법 제14조, 지방세법 제109조 제1항, 구 지방세특례제한법 제13조 제2항 등의 해석에 관한 법리를 오해한 잘못이 없다" -/
  f2 : w.holding = some .completedReclamation
  /-- [원심 광주고등법원 2023-02-09 선고 2022누11490 · a37] 원문: "위 사업으로 조성된 토지는 공유수면법의 규정에 따라 국가에게 귀속되는 토지와 매립면허취득자(사업시행자)에게 귀속되는 토지가 구분되어 있고, 이 사건 토지는 매립면허취득자(사업시행자)에게 귀속된 토지인"
  상급심이 수긍함: [s20] "원심판결 이유를 관련 규정과 법리 및 기록에 비추어 살펴보면, 원심의 판단에 상고이유 주장과 같이 실질과세원칙, 농어촌정비법 제14조, 지방세법 제109조 제1항, 구 지방세특례제한법 제13조 제2항 등의 해석에 관한 법리를 오해한 잘못이 없다" -/
  f3 : w.awardedToLicensee = some true
  /-- [원심 광주고등법원 2023-02-09 선고 2022누11490 · a46] 원문: "원고는 이 사건 토지에 관한 임대료 등을 농지관리기금에 납입하였다"
  상급심이 수긍함: [s20] "원심판결 이유를 관련 규정과 법리 및 기록에 비추어 살펴보면, 원심의 판단에 상고이유 주장과 같이 실질과세원칙, 농어촌정비법 제14조, 지방세법 제109조 제1항, 구 지방세특례제한법 제13조 제2항 등의 해석에 관한 법리를 오해한 잘못이 없다" -/
  f4 : w.leasedOut = some true

theorem holding (w : World) (hf : Findings w) : Liable w := by
  exact Or.inl ⟨Or.inl (Nat.le_trans (by decide) hf.f1), ActualOwner.completedReclamation hf.f2 hf.f3 hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 20200601
    holding := some .completedReclamation
    awardedToLicensee := some true
    leasedOut := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyTaxpayer.Cases.C2023Du37315
