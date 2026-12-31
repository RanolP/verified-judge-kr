import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2022-01-27 선고 2018두39027 (경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-01-27_2018두39027.md` (sha256 `ffee53693ea2f645…`).
문장 대장: `docs/cit40/ledger/2018두39027.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2018Du39027

namespace I1

/-!
## 쟁점 2018두39027-1 — 검증용(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다
[s29] 원문: "피고의 상고이유 주장은 정당하다"

이 판결이 스스로 세운 법리로 증명함: deferredRent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "감액되지 않고 남은 부분을 ‘이 사건 거부처분’" -/
  f1 : w.disp = true
  /-- [s9] 원문: "매년 토지사용료를 지급" -/
  f2 : w.item = Item.lease
  /-- [s9] 원문: "원고 소유의 토지(이하 ‘이 사건 토지’라 한다)에 각각 건축물을 신축하여 일정한 기간 동안 사용하면서 매년 토지사용료를 지급하고 토지사용기간 만료 후에는 원고에게 해당 건축물의 소유권을 무상으로 이전하기로 한 것" -/
  f3 : w.groundLease = true
  /-- [s9] 원문: "일정한 기간 동안 사용하면서 매년 토지사용료를 지급" -/
  f4 : w.rentTermOverYear = true
  /-- [s14] 원문: "이 사건 각 건축물의 토지사용기간 만료 시 가액을 토지사용기간으로 안분한 금액을 기초로" -/
  f5 : w.rentIncluded = some .endValueProrated
  /-- [s11] 원문: "2008 사업연도부터 2012 사업연도까지의 각 법인세" -/
  f6 : ∃ n, w.yName = some n ∧ 2008 ≤ n ∧ n ≤ 2012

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
    yName := some 2008 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2018Du39027
