import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2005-10-14 선고 2005도4494 (부동산중개업법위반)

원문: precedent-kr `형사/대법원/대법원_2005-10-14_2005도4494.md` (sha256 `241a0928354eca41…`).
문장 대장: `docs/broker33/ledger/2005도4494.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2005Do4494

namespace I1

/-!
## 쟁점 2005도4494-1 — 보정용

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s15] 원문: "직접거래를 한 것으로 볼 수 없다는 이유로 무죄를 선고한 결론에 있어서는 정당하고"

**미증명** (vocab_gap): 순환: 중개의뢰를 받았는지(requested)와 직접 상대방이 되었는지(dealRole)가 바로 쟁점이고, 법원은 확정금 3억 원 지급·손익 귀속 약정이 위임·도급의 복합 계약이라는 평가를 거쳐 둘 다 부정했다. 그 약정의 내용을 옮길 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고인이 공소외인과 직접거래를 한 것으로 볼 수 없다는 이유로 무죄를 선고한" -/
  f1 : w.charge = some .selfDeal
  /-- [s12] 원문: "이 사건 토지의 소유자인 공소외인" -/
  f2 : w.object = some .land

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .selfDeal
    object := some .land }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2005Do4494
