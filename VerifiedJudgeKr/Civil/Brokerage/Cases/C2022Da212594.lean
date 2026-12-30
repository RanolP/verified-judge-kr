import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2022-06-30 선고 2022다212594 (공제금등청구의소)

원문: precedent-kr `민사/대법원/대법원_2022-06-30_2022다212594.md` (sha256 `4c7137dd04a7059a…`).
문장 대장: `docs/broker33/ledger/2022다212594.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2022Da212594

namespace I1

/-!
## 쟁점 2022다212594-1 — 검증용(사후 검증)

법원의 결론: 중개업자의 확인·설명의무 등 주의의무 위반이 있다
[s28] 원문: "공인중개사의 중개계약상 의무 위반을 부정한 원심의 판단에는 공인중개사의 주의의무에 관한 법리를 오해한 잘못이 있다"

**미증명** (no_facts): 의뢰인이 그 정보를 믿고 계약했다는 사실(reliedOn)을 직접 말하는 구절이 없다. 법원은 실제 보증금 합계액을 알았다면 임차하지 않았을 개연성이 충분하다고만 했고, 이는 의무 위반을 인정하는 평가의 일부다. 설명서에는 불응 사실만이 아니라 보증금 합계액도 적혀 있어 설명 불이행이나 조사 불이행의 사실로 바로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "기존 임차인들의 보증금을 전부 합하면 11억 원이 넘었다" -/
  f1 : w.item = some .otherTenancies
  /-- [s13] 원문: "원고 2는 2016. 10. 15. 이 사건 다가구주택 (호수 1 생략)을 임대차보증금 7,500만 원에 임차하는 계약을 맺었다" -/
  f2 : w.clientSide = some .acquirer
  /-- [s23] 원문: "공인중개사가 중개대상물 확인·설명서에 적은 5억 원 또는 6억 원은 당시 이 사건 다가구주택 임차인들의 실제 보증금 합계액 11억여 원에 크게 못 미치는 금액이고" -/
  f3 : w.wrongInfo = some true
  /-- [s25] 원문: "그 합계라고 알려 준 금액을 그대로 적어 주었을 뿐" -/
  f4 : w.verified = some false
  /-- [s13] 원문: "이 사건 다가구주택 (호수 1 생략)을 임대차보증금 7,500만 원에 임차하는 계약을 맺었다" -/
  f5 : w.multiHousehold = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : DutyItem w ∧ w.clientSide = some .acquirer ∧ w.wrongInfo = some true ∧ w.verified = some false := by
  exact ⟨by simp [DutyItem, hf.f1, hf.f5], hf.f2, hf.f3, hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some .otherTenancies
    clientSide := some .acquirer
    wrongInfo := some true
    verified := some false
    multiHousehold := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2022Da212594
