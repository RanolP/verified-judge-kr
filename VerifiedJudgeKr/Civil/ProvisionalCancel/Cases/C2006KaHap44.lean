import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 광주지방법원 2006-03-29 선고 2006카합44 (가압류취소)

원문: precedent-kr `민사/하급심/광주지방법원_2006-03-29_2006카합44.md` (sha256 `9f1a876088f2d7bb…`).
문장 대장: `docs/prov288/ledger/2006카합44.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2006KaHap44

namespace I1

/-!
## 쟁점 2006카합44-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 없다
[s28] 원문: "신청인의 이 사건 신청은 이유 없으므로 이를 기각하기로"

이 판결이 스스로 세운 법리로 증명함: period_by_start
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "가압류집행 후 10년이 경과하도록 본안의 소를 제기하지 아니하여야 비로소 그 취소가 가능하다고 할 것인데" -/
  f1 : w.ground = some .noSuit
  /-- [s25] 원문: "이 사건 가압류결정은 1996. 8. 16. 그 집행이 이루어진 사실" -/
  f2 : w.start = some (.executed 19960816)
  /-- [s25] 원문: "2006. 3. 9.까지 이 사건 가압류결정에 대한 본안소송을 제기하지 아니한 사실" -/
  f3 : w.action = some (.noneThrough 20060309)

theorem holding (w : World) (hf : Findings w) : ¬ CancelGround w := by
  simp only [CancelGround, hf.f1]
  intro ⟨e, he, _, hp⟩
  simp only [StartsOn, hf.f2] at he
  subst he
  simp only [hf.f3] at hp
  rw [suitYears_ten w (by decide)] at hp
  revert hp; decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .noSuit
    start := some (.executed 19960816)
    action := some (.noneThrough 20060309) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2006KaHap44
