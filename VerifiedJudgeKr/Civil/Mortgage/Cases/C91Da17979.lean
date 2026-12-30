import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 1991-09-10 선고 91다17979 (채무부존재확인등)

원문: precedent-kr `민사/대법원/대법원_1991-09-10_91다17979.md` (sha256 `5d08bfa66a174d98…`).
문장 대장: `docs/mort360/ledger/91다17979.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C91Da17979

namespace I1

/-!
## 쟁점 91다17979-1 — hold-out(사후 검증)

법원의 결론: 근저당권의 소멸(말소)을 구할 수 있다
[s8] 원문: "원고의 청구를 인용한 조치는 수긍이 되고"

**미증명** (no_facts): 변제공탁액은 있으나 그때 피담보채권이 확정되어 있었는지, 공탁액이 실행비용을 포함한 구상금채무 전액 이상인지 말하는 구절이 없다. 구절은 누가 공탁하였는지도 적지 않는다. 법원은 소멸 주장을 받아들인 원심을 수긍한다고만 하였다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고가 위 조합에 대위변제한 금 21,916,712원을 변제공탁하였으므로" -/
  f1 : w.paid = some (.amount 21916712)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paid := some (.amount 21916712) }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 91다17979-2 — hold-out(사후 검증)

법원의 결론: 그 채권은 근저당권으로 담보되지 않는다
[s9] 원문: "경매신청 이후에 발생한 원금채권은 그 근저당권에 의하여 담보되지 아니한다 할 것인 바"

**미증명** (no_facts): 원심의 가정적 판단을 수긍한 것이어서, 이 사건에서 경매신청과 개시결정이 언제 있었고 어떤 원금채권이 그 뒤에 생겼는지 말하는 구절이 없다.
-/

end I2

end VJK.Civil.Mortgage.Cases.C91Da17979
