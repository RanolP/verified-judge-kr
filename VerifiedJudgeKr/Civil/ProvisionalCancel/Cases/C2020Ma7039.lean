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

이 판결이 스스로 세운 법리로 증명함: predecessor_judgment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "원심은 이 사건 가압류결정을 제3호 사유로 취소하였는바" -/
  f1 : w.ground = some .noSuit
  /-- [s10] 원문: "2005. 8. 29. 그 기입등기가 마쳐졌다" -/
  f2 : w.start = some (.executed 20050829)
  /-- [s10] 원문: "가압류결정(이하 ‘이 사건 가압류결정’이라 한다)을 받았고" -/
  f3 : w.form = some .decision
  /-- [s8] 원문: "2001. 3. 29. 위 판결이 확정되었다" -/
  f4 : w.action = some (.predecessorFinal 20010329)

theorem holding (w : World) (hf : Findings w) : ¬ w.exceptional → ¬ CancelGround w := by
  intro hx
  simp only [CancelGround, hf.f1]
  intro ⟨e, he, _, hp⟩
  simp only [StartsOn, hf.f2] at he
  subst he
  simp only [hf.f4] at hp
  exact hp.1.elim (fun h => h (by decide)) hx

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .noSuit
    start := some (.executed 20050829)
    form := some .decision
    action := some (.predecessorFinal 20010329) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2020Ma7039
