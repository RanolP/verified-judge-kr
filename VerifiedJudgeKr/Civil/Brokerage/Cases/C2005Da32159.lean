import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2007-12-20 선고 2005다32159 (약정금)

원문: precedent-kr `민사/대법원/대법원_2007-12-20_2005다32159.md` (sha256 `da205611092070fb…`).
문장 대장: `docs/broker33/ledger/2005다32159.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2005Da32159

namespace I1

/-!
## 쟁점 2005다32159-1 — 보정용

법원의 결론: 보수 약정의 전부 또는 한도를 넘는 부분이 무효다
[s15] 원문: "원고와 피고 사이의 부동산 중개수수료 약정은 부동산중개업법 관련 법령 및 ‘제주도 부동산 중개수수료 및 실비의 기준과 한도 등에 관한 조례’에서 정한 중개수수료의 한도를 초과하는 범위 내에서 무효라는 전제 아래"

**미증명** (no_facts): 판결문에 약정하거나 받은 수수료의 액수, 거래가액, 조례의 한도액이 없다(“판시 각 사실”이라고만 한다). 한도를 초과한다는 판단을 통째로 전제로 받으면 결론을 되풀이하는 것이 된다
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고와 피고 사이의 부동산 중개수수료 약정" -/
  f1 : w.object = some .realEstate

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .realEstate }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2005Da32159
