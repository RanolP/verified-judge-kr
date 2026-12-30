import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1990-12-26 선고 90다8541 (가압류결정취소)

원문: precedent-kr `민사/대법원/대법원_1990-12-26_90다8541.md` (sha256 `618f322a50a3a61e…`).
문장 대장: `docs/prov288/ledger/90다8541.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C90Da8541

namespace I1

/-!
## 쟁점 90다8541-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 없다
[s9] 원문: "제소명령불준수를 원인으로 하여서는 이 사건 가압류결정을 취소할 수 없는 것이라고 판시한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: late_suit_old_law
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "제소명령불준수를 원인으로 하여서는 이 사건 가압류결정을 취소할 수 없는 것" -/
  f1 : w.ground = some .order
  /-- [s9] 원문: "1989.11.6. 제주지방법원에 가압류채무자를 상대로 대여금청구의 본안의 소를 제기하였으므로" -/
  f2 : w.suitOn = some 19891106
  /-- [s9] 원문: "피신청인은 이 사건 제1심 변론종결 이전인 1989.11.6. 제주지방법원에 가압류채무자를 상대로 대여금청구의 본안의 소를 제기하였으므로" -/
  f3 : w.suer = some .creditor
  /-- [s9] 원문: "이 사건 가압류결정" -/
  f4 : w.form = some .decision
  /-- [m1] 원문: "민사소송법 제705조" -/
  f5 : w.citedAct = some .procedure
  /-- [s9] 원문: "이 사건 제1심 변론종결 이전인 1989.11.6. 제주지방법원에 가압류채무자를 상대로 대여금청구의 본안의 소를 제기하였으므로" -/
  f7 : w.suitState = some .filed

theorem holding (w : World) (hf : Findings w) : ¬ CancelGround w := by
  simp only [CancelGround, hf.f1]
  rintro (⟨⟨h, _⟩, _⟩ | ⟨_, _, h | h⟩)
  · simp [hf.f5] at h
  · simp [NoLiveSuit, hf.f7] at h
  · simp [WrongSuer, hf.f3] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .order
    suitOn := some 19891106
    suer := some .creditor
    form := some .decision
    citedAct := some .procedure
    suitState := some .filed }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C90Da8541
