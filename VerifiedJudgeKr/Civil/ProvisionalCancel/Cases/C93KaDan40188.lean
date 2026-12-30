import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 서울민사지방법원 1993-10-05 선고 93카단40188 (가처분결정취소)

원문: precedent-kr `민사/하급심/서울민사지방법원_1993-10-05_93카단40188.md` (sha256 `dd87b784ac186445…`).
문장 대장: `docs/prov288/ledger/93카단40188.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C93KaDan40188

namespace I1

/-!
## 쟁점 93카단40188-1 — 검증용(사후 검증)

법원의 결론: 신청인이 든 취소사유가 없다
[s9] 원문: "신청인의 이 사건 신청을 받아들일 수 없으므로 이를 기각하기로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "비록 피신청인이 제소명령에서 정한 기간 내에 소를 제기하지 아니하였다 하더라도 그 후 그로 인한 가압류취소 사건" -/
  f1 : w.ground = some .order
  /-- [s7] 원문: "피신청인이 1993.6.19. 위 명령을 송달받았음에도" -/
  f2 : w.orderServed = some 19930619
  /-- [s8] 원문: "피신청인이 1993.9.9. 신청인을 상대로 소를 제기한 사실" -/
  f3 : w.suitOn = some 19930909
  /-- [s8] 원문: "피신청인이 1993.9.9. 신청인을 상대로 소를 제기한 사실" -/
  f4 : w.suer = some .creditor
  /-- [s7] 원문: "1993.2.19. 에 한 가압류결정" -/
  f5 : w.form = some .decision
  /-- [m1] 원문: "민사소송법 제705조" -/
  f6 : w.citedAct = some .procedure
  /-- [s8] 원문: "피신청인이 1993.9.9. 신청인을 상대로 소를 제기한 사실을 인정할 수 있다" -/
  f7 : w.suitState = some .filed

theorem holding (w : World) (hf : Findings w) : ¬ CancelGround w := by
  simp only [CancelGround, hf.f1]
  rintro (⟨⟨h, _⟩, _⟩ | ⟨_, _, h | h⟩)
  · simp [hf.f6] at h
  · simp [NoLiveSuit, hf.f7] at h
  · simp [WrongSuer, hf.f4] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .order
    orderServed := some 19930619
    suitOn := some 19930909
    suer := some .creditor
    form := some .decision
    citedAct := some .procedure
    suitState := some .filed }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C93KaDan40188
