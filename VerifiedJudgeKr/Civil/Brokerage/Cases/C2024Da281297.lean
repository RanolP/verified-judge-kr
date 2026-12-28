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

**미증명** (rule_gap): 참가인은 임대인이 자료 요구에 불응한 사실과 구두로 말한 금액을 확인·설명서에 적어 교부했다. 그렇더라도 세대 수와 시세 등으로 선순위 보증금이 얼마나 있을 수 있는지 조사해 설명할 의무가 있다는 이 판결의 법리는 규칙에 없다. 규칙의 explained는 불응 사실의 설명도 설명으로 보아 이 사안에서 값을 정할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "이 사건 다가구주택 중 303호를 임대차보증금 6,500만 원에 임차하는 이 사건 임대차계약을 체결하였다" -/
  f1 : w.object = some .building
  /-- [s17] 원문: "개업공인중개사인 피고보조참가인(이하 ‘참가인’이라고 한다)의 중개로" -/
  f2 : w.dealRole = some .intermediary
  /-- [s17] 원문: "중개로 2021. 3. 3. 소외인으로부터 총 15가구로 구성된 이 사건 다가구주택 중 303호를 임대차보증금 6,500만 원에 임차하는 이 사건 임대차계약을 체결하였다" -/
  f3 : w.stage = some .forming
  /-- [s27] 원문: "선순위 임대차보증금채권이 얼마나 있을 수 있는지" -/
  f4 : w.item = some .otherTenancies
  /-- [s17] 원문: "원고는 개업공인중개사인 피고보조참가인(이하 ‘참가인’이라고 한다)의 중개로 2021. 3. 3. 소외인으로부터 총 15가구로 구성된 이 사건 다가구주택 중 303호를 임대차보증금 6,500만 원에 임차하는" -/
  f5 : w.clientSide = some .acquirer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LiabilityAct w ∧ DutyItem w ∧ w.clientSide = some .acquirer := by
  exact ⟨Or.inl (brokerageAct_of_forming w (objectOk_of w hf.f1 (by simp [Obj.Covered])) hf.f2 hf.f3), by simp only [DutyItem, hf.f4], hf.f5⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    dealRole := some .intermediary
    stage := some .forming
    item := some .otherTenancies
    clientSide := some .acquirer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2024Da281297
