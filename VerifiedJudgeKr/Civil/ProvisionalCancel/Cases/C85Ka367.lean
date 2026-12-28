import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 서울고등법원 1985-10-17 선고 85카367 (사정변경에의한가압류취소청구사건)

원문: precedent-kr `민사/하급심/서울고등법원_1985-10-17_85카367.md` (sha256 `911dc6beab6f6fcb…`).
문장 대장: `docs/prov288/ledger/85카367.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C85Ka367

namespace I1

/-!
## 쟁점 85카367-1 — 검증용(사후 검증)

법원의 결론: 신청인이 든 취소사유가 없다
[s15] 원문: "위 제1심 판결에 의하여 위 가압류결정 전부를 취소할 만한 사정의 변경이 있었다고는 할 수 없고"

**미증명** (rule_gap): [순환] 다툼은 피신청인 패소의 제1심 판결이 상급심에서 취소될 염려가 없는지이다(s15). ¬reversalUnlikely는 그 판단 자체이므로 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "위 제1심 판결에 의하여 위 가압류결정 전부를 취소할 만한 사정의 변경이 있었다고는 할 수 없고" -/
  f1 : w.ground = some .changed
  /-- [s14] 원문: "위 가압류의 본안사건에서 1985.4.12. 패소판결을 선고받은 사실을 인정할 수 있으며 위 판결에 대하여 피신청인이 불복항소한 사실은 당원에 현저하다" -/
  f2 : w.circumstance = some .lostPending
  /-- [s13] 원문: "위 부동산에 관하여 가압류결정을 한 사실" -/
  f3 : w.measure = some .attachment
  /-- [s13] 원문: "위 부동산에 관하여 가압류결정을 한 사실" -/
  f4 : w.form = some .decision

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ CancelGround w ↔ ¬ w.reversalUnlikely := by
  simp only [CancelGround, hf.f1, Changed, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .lostPending
    measure := some .attachment
    form := some .decision }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 85카367-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 파기환송, 규칙 밖의 이유 등)
[s15] 원문: "위 가압류결정중 그 해방 공탁금액은 위 금 3,800,000원으로 감액함이 상당하다 할 것이니 신청인의 주장은 이에 한하여만 그 이유있다"

**미증명** (rule_gap): 법원은 380만 원을 넘는 패소 부분은 상급심에서도 취소될 염려가 없다고 하면서도 가압류를 일부 취소하지 않고 해방공탁금액만 감액했다(s4·s5·s15·s16). 피보전채권 일부에 사정변경이 있을 때 해방공탁금액을 줄이는 법리는 규칙에 없다. 취소될 염려가 없다는 판단은 다툰 점이라 전제로 받으면 순환이므로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "위 제1심 판결에 의하여 위 가압류결정 전부를 취소할 만한 사정의 변경이 있었다고는 할 수 없고" -/
  f1 : w.ground = some .changed
  /-- [s14] 원문: "위 가압류의 본안사건에서 1985.4.12. 패소판결을 선고받은 사실을 인정할 수 있으며 위 판결에 대하여 피신청인이 불복항소한 사실은 당원에 현저하다" -/
  f2 : w.circumstance = some .lostPending
  /-- [s13] 원문: "위 부동산에 관하여 가압류결정을 한 사실" -/
  f3 : w.measure = some .attachment

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .lostPending
    measure := some .attachment }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ProvisionalCancel.Cases.C85Ka367
