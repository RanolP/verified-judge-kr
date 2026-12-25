import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 1986-06-24 선고 85누353 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-06-24_85누353.md` (sha256 `5cf8eab1fa08459d…`).
문장 대장: `docs/pit101/ledger/85누353.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C85Nu353

namespace I1

/-!
## 쟁점 85누353-1 — hold-out(사후 검증)

법원의 결론: 처분이 위법하다(부인 요건 불충족 또는 시가 산정 위법)
[s16] 원문: "임대료상당 소득금액 추계가 합리성 없는 것이라고 판단한 조처는 정당"

**미증명** (other): 산정 방법이 "합리적인 방법이 아니다"라는 판단이 곧 결론이라 전제로 받지 않았다. 이 방법의 위법을 사실에서 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "1978, 1979, 1980년도의 임대료상당 소득금액" -/
  f1 : w.basis = .art55Pre1982
  /-- [s13] 원문: "무상대여한 판시 임야" -/
  f2 : w.deal = .provide
  /-- [s13] 원문: "무상대여" -/
  f3 : w.price = 0
  /-- [s13] 원문: "경락취득한 가격 113,420,000원에 국세청장이 고시한 각 해당년도의 지가상승지수를 곱하여" -/
  f4 : w.usedMethod = some .indexedAuctionPrice

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55Pre1982
    deal := .provide
    usedMethod := some .indexedAuctionPrice }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C85Nu353
