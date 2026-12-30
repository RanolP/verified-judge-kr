import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대전고등법원 2005-08-24 선고 2005나4664 (가압류취소)

원문: precedent-kr `민사/하급심/대전고등법원_2005-08-24_2005나4664.md` (sha256 `8a2a533d3f73e61e…`).
문장 대장: `docs/prov288/ledger/2005나4664.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2005Na4664

namespace I1

/-!
## 쟁점 2005나4664-1 — 검증용(사후 검증)

법원의 결론: 신청인이 든 취소사유가 있다
[s25] 원문: "위 확정판결의 심판대상이었던 210,630,000원을 청구채권으로 하는 부분은 더 이상 이를 유지할 수 없는 사정의 변경이 생겼다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "사정변경에 따라 이를 취소하여야 할 것이므로, 신청인의 이 사건 신청은 위 인정 범위 내에서 이유 있어 이를 인용하고, 나머지 신청은 이유 없어 이를 기각하여야 할 것인바" -/
  f1 : w.ground = some .changed
  /-- [s25] 원문: "위 확정판결에서 피신청인이 패소한 부분은 그 패소판결의 확정으로" -/
  f2 : w.circumstance = some .lostFinal
  /-- [s17] 원문: "부동산에 관하여 가압류결정" -/
  f3 : w.measure = some .attachment
  /-- [s17] 원문: "부동산에 관하여 가압류결정" -/
  f4 : w.form = some .decision

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "위 확정판결에서 피신청인이 패소한 부분은 그 패소판결의 확정으로, 피신청인이 승소한 부분은 신청인의 변제공탁으로 각 보전의 필요성 및 피보전권리가 소멸하여" -/
  a1 : ¬ w.notYetAccrued

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CancelGround w := by
  simp only [CancelGround, hf.f1, Changed, hf.f2]
  exact ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .lostFinal
    measure := some .attachment
    form := some .decision
    notYetAccrued := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005나4664-2 — 검증용(사후 검증)

법원의 결론: 신청인이 든 취소사유가 있다
[s25] 원문: "위 확정판결의 심판대상이었던 210,630,000원을 청구채권으로 하는 부분은 더 이상 이를 유지할 수 없는 사정의 변경이 생겼다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "사정변경에 따라 이를 취소하여야 할 것이므로, 신청인의 이 사건 신청은 위 인정 범위 내에서 이유 있어 이를 인용하고, 나머지 신청은 이유 없어 이를 기각하여야 할 것인바" -/
  f1 : w.ground = some .changed
  /-- [s25] 원문: "신청인이 위 확정판결에 따른 금액을 변제공탁한 사실은 위에서 본 바와 같은바" -/
  f2 : w.circumstance = some .claimGone
  /-- [s17] 원문: "부동산에 관하여 가압류결정" -/
  f3 : w.measure = some .attachment
  /-- [s17] 원문: "부동산에 관하여 가압류결정" -/
  f4 : w.form = some .decision

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "피신청인이 승소한 부분은 신청인의 변제공탁으로 각 보전의 필요성 및 피보전권리가 소멸하여" -/
  a1 : w.claimExtinguished

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CancelGround w := by
  simp only [CancelGround, hf.f1, Changed, hf.f2]
  exact ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .claimGone
    measure := some .attachment
    form := some .decision
    claimExtinguished := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2005나4664-3 — 검증용(사후 검증)

법원의 결론: 신청인이 든 취소사유가 있다
[s26] 원문: "위 청구금액을 초과하는 부분에 한하여 이를 더 이상 유지할 수 없는 사정변경이 생겼다고 할 것이다"

**미증명** (rule_gap): [순환] 취하한 부분 가운데 새 본안소송에서 청구하지 않은 부분의 결론은 피신청인이 보전의사를 포기했다고 볼 것인지로 정해진다(s26). abandoned는 그 판단 자체라 전제로 받지 않았다. 취하 뒤 일부만 다시 청구한 사실에서 나머지의 포기를 끌어내는 규칙도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "사정변경에 따라 이를 취소하여야 할 것이므로, 신청인의 이 사건 신청은 위 인정 범위 내에서 이유 있어 이를 인용하고, 나머지 신청은 이유 없어 이를 기각하여야 할 것인바" -/
  f1 : w.ground = some .changed
  /-- [s26] 원문: "피신청인이 제1심 소송계속중 이를 위 확정판결의 심판대상인 청구에서 수량적으로 분할하여 소를 취하한 것에 불과하므로" -/
  f2 : w.circumstance = some .suitWithdrawn
  /-- [s17] 원문: "부동산에 관하여 가압류결정" -/
  f3 : w.measure = some .attachment
  /-- [s17] 원문: "부동산에 관하여 가압류결정" -/
  f4 : w.form = some .decision

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : CancelGround w ↔ w.abandoned := by
  simp only [CancelGround, hf.f1, Changed, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .suitWithdrawn
    measure := some .attachment
    form := some .decision }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2005나4664-4 — 검증용(사후 검증)

법원의 결론: 신청인이 든 취소사유가 없다
[s26] 원문: "이 사건 가압류결정은 위 225,105,756원의 범위 내에서 그 피보전권리와 보전의 필요성이 남아 있고"

**미증명** (rule_gap): [순환] 다툼은 별개의 본안소송으로 구하는 225,105,756원에 관하여 피보전권리와 보전의 필요성이 남아 있는지이다(s23·s26). 보전의사를 포기하지 않았다는 판단(¬abandoned)이 곧 결론이고, 그 말도 "달리 볼 만한 사정이 없는 한"이라는 유보로만 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "사정변경에 따라 이를 취소하여야 할 것이므로, 신청인의 이 사건 신청은 위 인정 범위 내에서 이유 있어 이를 인용하고, 나머지 신청은 이유 없어 이를 기각하여야 할 것인바" -/
  f1 : w.ground = some .changed
  /-- [s26] 원문: "피신청인이 제1심 소송계속중 이를 위 확정판결의 심판대상인 청구에서 수량적으로 분할하여 소를 취하한 것에 불과하므로" -/
  f2 : w.circumstance = some .suitWithdrawn
  /-- [s17] 원문: "부동산에 관하여 가압류결정" -/
  f3 : w.measure = some .attachment
  /-- [s17] 원문: "부동산에 관하여 가압류결정" -/
  f4 : w.form = some .decision

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ CancelGround w ↔ ¬ w.abandoned := by
  simp only [CancelGround, hf.f1, Changed, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .suitWithdrawn
    measure := some .attachment
    form := some .decision }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Civil.ProvisionalCancel.Cases.C2005Na4664
