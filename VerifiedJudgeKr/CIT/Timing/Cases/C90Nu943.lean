import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1990-11-13 선고 90누943 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-11-13_90누943.md` (sha256 `2c9d688d6e693cde…`).
문장 대장: `docs/cit40/ledger/90누943.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C90Nu943

namespace I1

/-!
## 쟁점 90누943-1 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (no_facts): 수출 완료일·환급일과 사업연도의 기간이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "수출을 완료한 물품에 대한 관세환급금" -/
  f1 : w.item = Item.claim

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.claim }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 90누943-2 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다
[s10] 원문: "익금에서 공제를 구할 수 없다는 원심의 판단도 정당"

이 판결이 스스로 세운 법리로 증명함: priorError
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1984, 1985 사업연도의 이 사건 과세처분의 익금에서 공제를 구할 수 없다" -/
  f1 : ∃ n, w.yName = some n ∧ 1984 ≤ n ∧ n ≤ 1985

theorem holding (w : World) (hf : Findings w) : w.errorName = some 1983 → Outside w := by
  intro h
  obtain ⟨n, hn, h1, h2⟩ := hf.f1
  exact Or.inr (.priorError _ _ h hn (Nat.lt_of_lt_of_le (by decide) h1) (by omega))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    yName := some 1984 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C90Nu943
