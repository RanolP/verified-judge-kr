import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1996-03-26 선고 95누13838 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-03-26_95누13838.md` (sha256 `2ece47024a7d9fca…`).
문장 대장: `docs/nts14/ledger/95누13838.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C95Nu13838

namespace I1

/-!
## 쟁점 95누13838-1 — hold-out(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s10] 원문: "특별부가세 면제대상에 해당한다고 볼 수는 없는 것이다"

이 판결이 스스로 세운 법리로 증명함: subsidiary_income
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "극동호텔의 소유재산 일체" -/
  f1 : .third ∈ w.owned
  /-- [s7] 원문: "극동호텔 소유의 부동산 및 동산과 부대시설 일체를 위 삼성생명보험 주식회사에" -/
  f2 : .third ∈ w.disposed

theorem holding (w : World) (hf : Findings w) : SubsidiaryAssetSaleNotExempt w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    owned := [.third],
    disposed := [.third] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C95Nu13838
