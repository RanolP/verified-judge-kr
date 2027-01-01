import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2017-12-22 선고 2014두44847 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-12-22_2014두44847.md` (sha256 `f2e08a7caf987dba…`).
문장 대장: `docs/pit101/ledger/2014두44847.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2014Du44847

namespace I1

/-!
## 쟁점 2014두44847-1 — 검증용(사후 검증)

법원의 결론: 처분이 위법하다(부인 요건 불충족 또는 시가 산정 위법)
[s66] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 조세법규의 해석, 소급과세금지의 원칙에 관한 법리를 오해한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: net_asset_floor
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2009. 12. 31. 법률 제9897호로 개정되기 전의 것) 제101조 제1항" -/
  f1 : w.basis = .art101
  /-- [s18] 원문: "2005. 3. 31." -/
  f2 : w.actDate = some 20050331
  /-- [s18] 원문: "1주당 10원(이하 ‘이 사건 양도가액’이라고 한다)에 양도" -/
  f3 : w.deal = .sale
  /-- [s18] 원문: "1주당 10원" -/
  f4 : w.price = 10
  /-- [s18] 원문: "럭키생명보험 주식회사" -/
  f5 : w.income = .transfer
  /-- [s20] 원문: "4촌 부계혈족" -/
  f6 : w.kin = some (.paternal 4)
  /-- [s60] 원문: "이 사건 회사의 순자산가액이 부수(-)이더라도" -/
  f7 : w.negativeNetAsset = some true

theorem holding (w : World) (hf : Findings w) : w.negativeNetAsset = some true ∧ w.actDate ≠ none ∧ ¬ NetAssetFloor w := by
  refine ⟨hf.f7, by simp [hf.f2], ?_⟩
  rintro ⟨d, hd, h⟩
  rw [hf.f2] at hd
  cases hd
  exact absurd h (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art101
    actDate := some 20050331
    deal := .sale
    price := 10
    income := .transfer
    kin := some (.paternal 4)
    negativeNetAsset := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C2014Du44847
