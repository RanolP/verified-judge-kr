import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1999-03-23 선고 98다63100 (가압류결정취소)

원문: precedent-kr `민사/대법원/대법원_1999-03-23_98다63100.md` (sha256 `b8919db76a89857f…`).
문장 대장: `docs/prov288/ledger/98다63100.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C98Da63100

namespace I1

/-!
## 쟁점 98다63100-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 없다
[s8] 원문: "이로써 가압류결정을 취소할 사유는 되지 못한다 할 것이다"

**미증명** (no_facts): 피압류채권의 부존재는 일반 법리 문장(s8)에만 있고 이 사건에서 신청인이 내세운 사정이라고 인정한 구절이 없다. 신청인이 든 사유가 사정변경이라는 구절도 없다(참조조문 제706조에는 본안 미제소 사유도 있다). 이 사실들이 있으면 target_absent 법리로 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "민사소송법 제703조, 제706조" -/
  f1 : w.citedAct = some .procedure

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    citedAct := some .procedure }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C98Da63100
