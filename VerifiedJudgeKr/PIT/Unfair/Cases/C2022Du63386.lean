import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2024-07-25 선고 2022두63386 (양도소득세부과처분취소[부동산 양도인의 동생이 대표자 겸 최대주주 지위에서 운영하는 회사가 구 소득세법 제101조 제1항의 양도소득 부당행위계산 부인과 관련한 ‘본인의 특수관계인’에 해당하는지 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2024-07-25_2022두63386.md` (sha256 `115396ebbb35e7a5…`).
문장 대장: `docs/pit101/ledger/2022두63386.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2022Du63386

namespace I1

/-!
## 쟁점 2022두63386-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s33] 원문: "원심법원에 환송하기로 하여"

**미증명** (court_undetermined): 본인의 지배적 영향력은 과세관청이 따로 증명해야 한다며 파기환송했다. 특수관계 여부의 결론이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2019. 12. 31. 법률 제16834호로 개정되기 전의 것) 제101조 제1항" -/
  f1 : w.basis = .art101
  /-- [s8] 원문: "2019. 3. 29." -/
  f2 : w.actDate = some 20190329
  /-- [s8] 원문: "490,000,000원에 양도하였다" -/
  f3 : w.deal = .sale
  /-- [s8] 원문: "490,000,000원" -/
  f4 : w.price = 490000000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art101
    actDate := some 20190329
    deal := .sale
    price := 490000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C2022Du63386
