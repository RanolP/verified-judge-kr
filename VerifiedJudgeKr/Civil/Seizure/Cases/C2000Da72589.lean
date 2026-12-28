import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2001-07-10 선고 2000다72589 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2001-07-10_2000다72589.md` (sha256 `bf0830af79199e15…`).
문장 대장: `docs/seiz246/ledger/2000다72589.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2000Da72589

namespace I1

/-!
## 쟁점 2000다72589-1 — 보정용

법원의 결론: 변제의 효과는 제3채무자에게 송달된 때 생긴다
[s10] 원문: "그 경정결정의 소급효를 인정할 수 없다고 한 원심의 판단은 정당하고"

**미증명** (no_facts): 경정결정이 제3채무자에게 송달된 날과 피압류채권의 상태를 말하는 구절이 없고, 이 사건 명령이 확정되었다는 사실 구절도 분명하지 않아 Perfected와 송달일이 서지 않는다. 효력이 당초 명령의 송달 때로 거슬러 올라가지 않는다는 부분만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "수원지방법원 성남지원이 1999. 5. 24. 피고의 채권압류 및 전부명령 신청에 대하여 착오로 채권압류 및 추심명령 결정을 하였고" -/
  f1 : w.ordered = some 19990524
  /-- [s9] 원문: "주문의 '위 압류된 채권은 채권자가 추심할 수 있다'를 '위 압류된 채권은 지급에 갈음하여 채권자에게 전부한다'로 경정" -/
  f2 : w.rectified = some .collectToTransfer
  /-- [s9] 원문: "'99타기1612 채권압류 및 전부명령'으로" -/
  f3 : w.order = some .transfer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : serviceDate w = w.rectServedOn := by
  simp only [serviceDate, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    ordered := some 19990524
    rectified := some .collectToTransfer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2000Da72589
