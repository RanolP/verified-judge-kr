import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2025-05-15 선고 2022두64693 (공정대표의무위반시정재심판정취소[사용자의 노동조합에 대한 차량 임차비용 지원 행위가 공정대표의무 위반에 해당하는지가 문제된 사건])

원문: precedent-kr `일반행정/대법원/대법원_2025-05-15_2022두64693.md` (sha256 `a0342fcd5e664791…`).
문장 대장: `docs/cba32/ledger/2022두64693.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2022Du64693

namespace I1

/-!
## 쟁점 2022두64693-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나(심리 미진 파기환송 등) 이 영역의 다른 결론이다
[s40] 원문: "합리적인 이유가 있다고 볼 여지가 크다"

**미증명** (court_undetermined): 대법원은 차량 사용기간 배분에 합리적인 이유가 있다고 볼 "여지가 크다"고 하여 원심의 위반 판단을 파기환송했을 뿐, 위반이 아니라고 단정하지 않았다. 위반이 아니라는 결론으로 읽더라도 합리적 이유의 유무(justified)가 바로 다툰 점이라 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2019년 교섭창구 단일화 절차에 참여하였고" -/
  f1 : w.participated = some true
  /-- [s15] 원문: "차량 3대를 임차비용 지급 방식으로 지원하기로 하고" -/
  f2 : w.treatment = some .money

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    participated := some true
    treatment := some .money }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2022Du64693
