import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2016-11-09 선고 2015다218785 (손해배상(건))

원문: precedent-kr `민사/대법원/대법원_2016-11-09_2015다218785.md` (sha256 `384323df73c4ebb1…`).
문장 대장: `docs/guar428/ledger/2015다218785.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2015Da218785

namespace I1

/-!
## 쟁점 2015다218785-1 — 검증용(사후 검증)

법원의 결론: 주채무의 감소가 보증채무에 미치지 않는다
[s20] 원문: "실권된 채권의 권리자의 보증인이나 물상보증인에 대한 권리에는 영향을 미치지 않는 것으로 보아야 할 것이므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이를 회생채권으로 신고하지 아니하고 회생채권자 목록에도 기재되지 않은 채 2010. 12. 27. 회생계획이 인가됨으로써 실권되었음을 알 수 있다" -/
  f1 : w.forfeitedOn = some 20101227

theorem holding (w : World) (hf : Findings w) : ¬ ForfeitureReaches w := by
  intro ⟨d, hd, _, h, _⟩
  rw [hf.f1] at hd
  cases hd
  exact absurd h (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    forfeitedOn := some 20101227 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2015Da218785
