import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1999-10-26 선고 99다37887 (가처분결정취소)

원문: precedent-kr `민사/대법원/대법원_1999-10-26_99다37887.md` (sha256 `48a5f584dec197c8…`).
문장 대장: `docs/prov288/ledger/99다37887.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C99Da37887

namespace I1

/-!
## 쟁점 99다37887-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 있다
[s8] 원문: "같은 취지의 원심 판단은 정당하고"

**미증명** (no_facts): 판결문에는 10년이 지난 뒤 본안의 소를 제기해도 취소를 막지 못한다는 법리와 원심 판단이 정당하다는 말뿐이다. 가처분을 집행한 날, 본안의 소를 제기한 날, 신청인이 든 취소사유를 말하는 사실 구절이 없다. 원심(서울고법 99나15032) 판결문은 자료에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "민사소송법 제706조 제2항" -/
  f1 : w.citedAct = some .procedure

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    citedAct := some .procedure }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C99Da37887
