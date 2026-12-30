import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 1985-05-28 선고 84후63 (거절사정)

원문: precedent-kr `특허/대법원/대법원_1985-05-28_84후63.md` (sha256 `a2b9946bae3a5e72…`).
문장 대장: `docs/design33/ledger/84후63.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C84Hu63

namespace I1

/-!
## 쟁점 84후63-1 — 보정용

법원의 결론: 등록요건을 갖추지 못했다(거절·무효 사유가 있다)
[s10] 원문: "의장법 제12조 제1항에 의하여 의장등록을 받을 수 없다"

**미증명** (vocab_gap): 순환: 선출원에 걸린다는 결론은 두 의장이 유사하다는 평가(similar)를 받아야 선다. 유사 여부가 상고심의 다툼이었다. 인용의장이 먼저 출원되었고 선출원의 지위를 잃을 사정이 거론되지 않는다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "심판청구인이 등록출원한 1982년 의장등록출원 제2679호" -/
  f1 : ∃ f, w.filed = some f ∧ 19820101 ≤ f ∧ f ≤ 19821231
  /-- [s9] 원문: "그 보다 선출원된 1976년 의장등록출원 제1433호" -/
  f2 : ∃ e, w.earlierFiled = some e ∧ 19760101 ≤ e ∧ e ≤ 19761231
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.priority = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.earlierStatus = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.earlierNonEntitled = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w ∧ EarlierDay w ∧ EarlierStands w := by
  obtain ⟨f, h1, h2, h3⟩ := hf.f1
  obtain ⟨e, g1, g2, g3⟩ := hf.f2
  refine ⟨⟨f, h1, Nat.le_trans (by decide) h2⟩, ⟨f, e, h1, g1, Nat.lt_of_le_of_lt g3 (Nat.lt_of_lt_of_le (by decide) h2), ?_⟩, by simp [hf.f5], e, g1, by simp [hf.f4]⟩
  intro p hp
  simp [hf.f3] at hp

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19820101
    earlierFiled := some 19760101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C84Hu63
