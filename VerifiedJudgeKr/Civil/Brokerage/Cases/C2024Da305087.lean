import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2025-12-04 선고 2024다305087 (공제금등청구의소[다세대주택 건물 중 임대의뢰인 소유의 특정 세대에 대한 임대차계약 중개 시 중개대상물 및 임대의뢰인 소유의 다른 세대에 공동저당권이 설정되어 있는 경우 개업공인중개사의 주의의무가 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2025-12-04_2024다305087.md` (sha256 `c6f0c772ecb76d3a…`).
문장 대장: `docs/broker33/ledger/2024다305087.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2024Da305087

namespace I1

/-!
## 쟁점 2024다305087-1 — 검증용(사후 검증)

법원의 결론: 중개업자의 확인·설명의무 등 주의의무 위반이 있다
[s38] 원문: "개업공인중개사로서의 확인·설명의무를 위반하였다고 볼 여지가 크다"

**미증명** (rule_gap): 규칙은 다른 임차인의 보증금 등을 다가구주택에서만 확인·설명할 사항으로 둔다. 다세대주택에서 임대인 소유의 다른 세대에 공동저당권이 있을 때 그 세대의 선순위권리와 임대차 현황까지 설명하여야 한다는 이 판결의 법리는 규칙에 없다. 그 사항이 설명할 사항인지가 바로 다투어진 점이어서 dutyItem을 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 건물 3층 (호수 1 생략)을, 2017. 12. 19. 원고 2에게 이 사건 건물 5층 (호수 2 생략)을 각 임대차보증금 60,000,000원에 임대하였다" -/
  f1 : w.object = some .building
  /-- [s11] 원문: "개업공인중개사로서 이 사건 각 임대차계약을 중개하였다" -/
  f2 : w.dealRole = some .intermediary
  /-- [s11] 원문: "개업공인중개사로서 이 사건 각 임대차계약을 중개하였다" -/
  f3 : w.stage = some .forming
  /-- [s11] 원문: "원고 2에게 이 사건 건물 5층 (호수 2 생략)을 각 임대차보증금 60,000,000원에 임대하였다" -/
  f4 : w.clientSide = some .acquirer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BrokerageAct w ∧ w.clientSide = some .acquirer := by
  exact ⟨brokerageAct_of_forming w (objectOk_of w hf.f1 (by simp [Obj.Covered])) hf.f2 hf.f3, hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    dealRole := some .intermediary
    stage := some .forming
    clientSide := some .acquirer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2024Da305087
