import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 서울고등법원 2010-04-01 선고 2010카합486 (가처분취소)

원문: precedent-kr `민사/하급심/서울고등법원_2010-04-01_2010카합486.md` (sha256 `ee8c0d696b357740…`).
문장 대장: `docs/prov288/ledger/2010카합486.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2010KaHap486

namespace I1

/-!
## 쟁점 2010카합486-1 — 검증용(사후 검증)

법원의 결론: 신청인이 든 취소사유가 없다
[s83] 원문: "가처분결정이 집행된 뒤에 3년간 본안을 제기하지 아니하였다고 보기 어려우므로, 이 사건 신청은 받아들이지 않는다"

**미증명** (rule_gap): [순환] 2009. 2. 16. 제기한 소가 이 가처분의 본안의 소인지가 바로 다툰 점이다(s48~s50, s58~s59). 그 날짜를 `action = suit`로 적으면 다툰 점의 결론을 전제로 받게 된다. 청구의 동일성을 사실에서 끌어내는 규칙도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s83] 원문: "가처분결정이 집행된 뒤에 3년간 본안을 제기하지 아니하였다고" -/
  f1 : w.ground = some .noSuit
  /-- [s69] 원문: "이 사건 가처분결정이 2006. 10. 23. 집행된 사실은 앞서 인정한 바와 같고" -/
  f2 : w.start = some (.executed 20061023)
  /-- [s69] 원문: "이 사건 가처분결정" -/
  f4 : w.form = some .decision

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.action = some (.suit 20090216) → ¬ CancelGround w := by
  intro ha
  simp only [CancelGround, hf.f1]
  intro ⟨e, he, _, hp⟩
  simp only [StartsOn, hf.f2] at he
  subst he
  simp only [ha] at hp
  rw [suitYears_three w (by decide) hf.f4] at hp
  revert hp; decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .noSuit
    start := some (.executed 20061023)
    form := some .decision }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010카합486-2 — 검증용(사후 검증)

법원의 결론: 신청인이 든 취소사유가 없다
[s73] 원문: "가처분취소사유에 해당하지 않음이 주장 자체로 명백하다"

**미증명** (rule_gap): [순환] 법원은 가처분 당시 피보전권리가 없었다거나 신청인에게 대항할 수 없다는 주장은 그 자체로 취소사유가 아니라고 했다(s73). 규칙의 claimGone은 처음부터 없었던 경우도 부존재가 분명하면 사정변경으로 보므로 이 법리를 담지 않는다. 피보전권리가 있다는 판단(s76)은 다툰 점이어서 ¬ w.claimExtinguished를 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s83] 원문: "이 사건 가처분결정을 취소할 만한 사정의 변경이 있다거나" -/
  f1 : w.ground = some .changed
  /-- [s73] 원문: "신청인의 위 주장들은 가처분결정 당시 피보전권리가 존재하지 않았다거나" -/
  f2 : w.circumstance = some .claimGone

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : CancelGround w ↔ w.claimExtinguished := by
  simp only [CancelGround, Changed, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .claimGone }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2010카합486-3 — 검증용(사후 검증)

법원의 결론: 신청인이 든 취소사유가 없다
[s81] 원문: "신청인의 위 주장은 이유 없다"

**미증명** (rule_gap): [순환] 재소금지로 피보전권리가 소멸했는지가 다툼이고 법원은 권리보호의 이익이 달라 재소금지가 적용되지 않는다고 했다(s80). ¬ w.claimExtinguished를 전제로 받을 수 없고, 재소금지의 법리는 규칙에 없다. 신청인이 내세운 사정(피보전권리 소멸)은 주장 문장(s51-s53)과 제목(s78)에만 있어 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s83] 원문: "이 사건 가처분결정을 취소할 만한 사정의 변경이 있다거나" -/
  f1 : w.ground = some .changed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.ProvisionalCancel.Cases.C2010KaHap486
