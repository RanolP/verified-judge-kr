import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2023-10-20 선고 2020마7039 (가압류취소)

원문: precedent-kr `민사/대법원/대법원_2023-10-20_2020마7039.md` (sha256 `32d910f0520406f5…`).
문장 대장: `docs/prov288/ledger/2020마7039.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2020Ma7039

namespace I1

/-!
## 쟁점 2020마7039-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 없다
[s21] 원문: "제3호 사유를 들어 가압류취소를 신청할 수는 없고"

**미증명** (vocab_gap): 한아름금고가 낸 소와 확정판결(2001. 3. 29. 확정)이 가압류 집행(2005. 8. 29.) 전에 있었다는 날짜는 있다. 그러나 소를 낸 사람은 피신청인이 아니라 채권양도인 한아름금고이고, 그 소를 가압류채권자인 피신청인의 본안의 소로 볼 수 있는지가 이 사건의 다툼이었다(원심은 당사자가 다르다는 것도 이유로 들었고, 대법원은 변론종결 후 승계인이라 기판력이 미친다고 보았다). `World`에는 전 채권자가 낸 소와 승계를 적을 필드가 없어, `action = suit`로 적으면 다툰 결론을 사실로 받는 순환이 된다. 그 소를 본안의 소로 본다는 가정 아래에서만 취소사유가 없다는 것을 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "원심은 이 사건 가압류결정을 제3호 사유로 취소하였는바" -/
  f1 : w.ground = some .noSuit
  /-- [s10] 원문: "2005. 8. 29. 그 기입등기가 마쳐졌다" -/
  f2 : w.start = some (.executed 20050829)
  /-- [s10] 원문: "가압류결정(이하 ‘이 사건 가압류결정’이라 한다)을 받았고" -/
  f3 : w.form = some .decision

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.action = some (.suit 20001107) → ¬ CancelGround w := by
  intro hact
  simp only [CancelGround, hf.f1]
  intro ⟨e, he, _, hp⟩
  simp only [StartsOn, hf.f2] at he
  subst he
  simp only [hact] at hp
  rw [suitYears_three w (by decide) hf.f3] at hp
  revert hp; decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .noSuit
    start := some (.executed 20050829)
    form := some .decision }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2020Ma7039
