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

**미증명** (no_facts): 법원은 다른 세대의 임차인에 관한 자료를 요구해 확인한 다음 설명하였다는 "사정은 발견되지 않는다"(s37)고만 했고, 설명하지 않았다거나 조사하지 않았다고 인정하지는 않았다. 결론도 의무를 위반하였다고 "볼 여지가 크다"이고 파기환송했다(s38). explained = some false나 investigated = some false는 구절보다 더 말하는 것이다. 다세대주택에서 임대인 소유의 다른 세대에 공동저당권이 있을 때 그 세대의 임대차 현황이 설명할 사항이라는, 원심이 부정하고 이 판결이 인정한 점(s18·s28·s30)만 부분 증명한다. 다른 세대의 등기부상 선순위권리도 설명할 사항이라는 점(s29)은 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 건물 3층 (호수 1 생략)을, 2017. 12. 19. 원고 2에게 이 사건 건물 5층 (호수 2 생략)을 각 임대차보증금 60,000,000원에 임대하였다" -/
  f1 : w.object = some .building
  /-- [s11] 원문: "개업공인중개사로서 이 사건 각 임대차계약을 중개하였다" -/
  f2 : w.dealRole = some .intermediary
  /-- [s11] 원문: "개업공인중개사로서 이 사건 각 임대차계약을 중개하였다" -/
  f3 : w.stage = some .forming
  /-- [s11] 원문: "원고 2에게 이 사건 건물 5층 (호수 2 생략)을 각 임대차보증금 60,000,000원에 임대하였다" -/
  f4 : w.clientSide = some .acquirer
  /-- [s37] 원문: "구분건물별로 임차인의 존부, 임대차보증금, 임대차의 시기와 종기 등에 관한 자료" -/
  f5 : w.item = some .otherTenancies
  /-- [s35] 원문: "중개대상물이 공동주택(다세대주택)임에도" -/
  f6 : w.multiplex = some true
  /-- [s36] 원문: "중개대상물을 포함하여 임대의뢰인 소외인 소유의 위 구분건물 23개에 이 사건 공동근저당권이 설정되어 있어" -/
  f7 : w.jointMortgage = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : DutyItem w := by
  simp [DutyItem, hf.f5, hf.f6, hf.f7]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    dealRole := some .intermediary
    stage := some .forming
    clientSide := some .acquirer
    item := some .otherTenancies
    multiplex := some true
    jointMortgage := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2024Da305087
