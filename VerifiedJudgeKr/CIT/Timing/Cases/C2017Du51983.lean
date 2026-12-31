import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2022-01-27 선고 2017두51983 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-01-27_2017두51983.md` (sha256 `d2beebf3695c0703…`).
문장 대장: `docs/cit40/ledger/2017두51983.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2017Du51983

namespace I1

/-!
## 쟁점 2017두51983-1 — 검증용(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다
[s35] 원문: "피고의 상고이유 주장은 이유 있다"

이 판결이 스스로 세운 법리로 증명함: deferredRent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "법인세 익금에 가산하여 이 사건 처분을 하였다" -/
  f1 : w.disp = true
  /-- [s13] 원문: "원고 소유의 토지(이하 ‘이 사건 토지’라 한다)에 각각 건축물을 신축하여 일정한 기간 동안 사용하면서 매년 토지사용료를 지급" -/
  f2 : w.item = Item.lease
  /-- [s13] 원문: "각각 건축물을 신축하여 일정한 기간 동안 사용하면서 매년 토지사용료를 지급하고 토지사용기간 만료 후에는 원고에게 해당 건축물의 소유권을 무상으로 이전하기로 하는 내용의 실시협약" -/
  f3 : w.groundLease = true
  /-- [s27] 원문: "임대료 지급기간이 1년을 초과하므로" -/
  f4 : w.rentTermOverYear = true
  /-- [s15] 원문: "토지사용기간 만료 시점의 이 사건 각 건축물의 시가를 감정평가한 금액을 전체 토지사용기간으로 안분한 금액을" -/
  f5 : w.rentIncluded = some .endValueProrated
  /-- [s10] 원문: "2005 내지 2007 사업연도 법인세를 증액경정·고지" -/
  f6 : ∃ n, w.yName = some n ∧ 2005 ≤ n ∧ n ≤ 2007

theorem holding (w : World) (hf : Findings w) : UpheldX w := by
  exact Or.inl ⟨hf.f1, Or.inr (.deferredRent hf.f2 hf.f3 hf.f4 hf.f5 (by obtain ⟨n, h, h1, _⟩ := hf.f6; exact ⟨n, h, Nat.le_trans (by decide) h1⟩))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := true
    item := .lease
    groundLease := true
    rentTermOverYear := true
    rentIncluded := some .endValueProrated
    yName := some 2005 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I7

/-!
## 쟁점 2017두51983-7 — 검증용(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (rule_gap): 토지 가치를 높인 조성비를 선수임대료로 보아 사용기간에 안분하는 규칙이 없다. 사업연도 기간도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s58] 원문: "토지사용료를 지급하며" -/
  f1 : w.item = Item.lease
  /-- [s61] 원문: "법인세 익금에 가산하여 이 사건 처분을 하였다" -/
  f2 : w.disp = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.lease
    disp := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I7

end VJK.CIT.Timing.Cases.C2017Du51983
