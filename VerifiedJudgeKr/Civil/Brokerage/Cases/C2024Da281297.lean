import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2025-12-04 선고 2024다281297 (공제금등청구의소)

원문: precedent-kr `민사/대법원/대법원_2025-12-04_2024다281297.md` (sha256 `e92f9d016a90a6df…`).
문장 대장: `docs/broker33/ledger/2024다281297.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2024Da281297

namespace I1

/-!
## 쟁점 2024다281297-1 — 검증용(사후 검증)

법원의 결론: 중개업자의 확인·설명의무 등 주의의무 위반이 있다
[s28] 원문: "참가인은 다가구주택의 중개업자로서 준수하여야 할 선량한 관리자의 주의의무를 다하지 않았고"

**미증명** (vocab_gap): 순환: 임대인이 총액으로 알려 준 금액을 적어 준 것으로 의무를 다했는지가 다툼이다. 설명하지 않았다는 구절은 법원의 판단 문장이고, "알려 준 총액을 검증하지 않고 전했다"를 적을 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "선순위 임대차보증금채권이 얼마나 있을 수 있는지" -/
  f1 : w.item = some .otherTenancies
  /-- [s17] 원문: "원고는 개업공인중개사인 피고보조참가인(이하 ‘참가인’이라고 한다)의 중개로 2021. 3. 3. 소외인으로부터 총 15가구로 구성된 이 사건 다가구주택 중 303호를 임대차보증금 6,500만 원에 임차하는" -/
  f2 : w.clientSide = some .acquirer
  /-- [s17] 원문: "총 15가구로 구성된 이 사건 다가구주택 중 303호를" -/
  f3 : w.multiHousehold = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some .otherTenancies
    clientSide := some .acquirer
    explained := some false
    multiHousehold := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2024Da281297
