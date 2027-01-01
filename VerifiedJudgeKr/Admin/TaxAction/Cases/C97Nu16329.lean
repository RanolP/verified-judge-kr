import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 1999-05-28 선고 97누16329 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-05-28_97누16329.md` (sha256 `81e4868a9f82bb7c…`).
문장 대장: `docs/adm19/ledger/97누16329.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C97Nu16329

namespace I1

/-!
## 쟁점 97누16329-1 — hold-out(사후 검증)

법원의 결론: 그 행위(부분)는 항고소송의 대상이 된다
[s14] 원문: "제3차 처분만이 이 사건 소송의 대상이 됨을 전제로, 피고의 본안전 항변을 배척한 것은 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: absorb, addition_slip, contest_first, slip_meaning, unnotified
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "제3차 처분을 심판의 대상으로 하여 제1차 처분의 위법을 다투는 이 사건 소" -/
  f1 : w.act = some (.determination .second)
  /-- [s8] 원문: "납세고지서(갑 제1호증)에는 단지 추가분인 상속세 금 17,163,480원" -/
  f2 : w.secondAddition = some 17163480
  /-- [s12] 원문: "이 사건 제2차 결정은 납세고지서에 의하여 통지된 바 없어" -/
  f3 : w.middleNoticed = some false

theorem holding (w : World) (hf : Findings w) : Reviewable w ∧ Barred { w with act := some (.determination .first) } ∧ CanContestFirst w := by
  exact ⟨.increase hf.f1 (.additionOnSlip 17163480 hf.f2 (by decide) hf.f3), .absorbed rfl (.additionOnSlip 17163480 hf.f2 (by decide) hf.f3),
    hf.f1, .additionOnSlip 17163480 hf.f2 (by decide) hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some (.determination .second)
    secondAddition := some 17163480
    middleNoticed := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.TaxAction.Ledger.Cases.C97Nu16329
