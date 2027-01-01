import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1979-12-11 선고 79도1334 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1979-12-11_79도1334.md` (sha256 `f59420ab2542a3d7…`).
문장 대장: `docs/badcheck2/ledger/79도1334.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C79Do1334

namespace I1

/-!
## 쟁점 79도1334-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s11] 원문: "예금부족 또는 무거래로 각 지급되지 아니할 것이라는 데 대하여 인식이 있었거나 예견할 수 있었다고 보기는 어렵다하여 유죄인정을 부정한 원심판단은"

**미증명** (other): 순환: 부도의 인식·예견가능성이 다툰 점인데, 없었다는 것은 법원의 결론 구절로만 받을 수 있다. 발행 뒤의 뜻밖의 사고에서 예견이 없었음을 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "선일자로 발행되었다는 취지의 사실" -/
  f1 : w.act = some .delivered

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .delivered }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 79도1334-2 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s12] 원문: "피고인에게는 무관한 것이라는 취지로 판단하였는 바"

**미증명** (no_facts): 다른 사람이 함부로 피고인 명의로 발행했다는 사실은 있으나 공모가 없다는 구절이 없다. 피고인과 무관하다는 말은 다툰 점에 대한 결론이어서 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "함부로 피고인 명의로 작성 발행한 사실" -/
  f1 : w.role = some .impersonated

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Drawer w → w.conspired := by
  intro h
  simp [Drawer, hf.f1] at h
  exact h.1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .impersonated }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.BadCheck.Cases.C79Do1334
