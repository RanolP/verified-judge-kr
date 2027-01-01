import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2014-01-23 선고 2013다207996 (근저당권이전부기등기)

원문: precedent-kr `민사/대법원/대법원_2014-01-23_2013다207996.md` (sha256 `9c84825fb414ecfc…`).
문장 대장: `docs/mort360/ledger/2013다207996.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2013Da207996

namespace I1

/-!
## 쟁점 2013다207996-1 — 보정용

법원의 결론: 후순위저당권자가 다른 부동산의 저당권을 대위할 수 없다
[s9] 원문: "물상보증인 소외 2 소유의 이 사건 연립에 관한 피고의 저당권을 대위행사할 수 없다"

이 판결이 스스로 세운 법리로 증명함: mixed_seq, mixed_seq_added
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "채무자 소외 1 회사 소유의 이 사건 □□공장 및 그 부지" -/
  f1 : w.ownerA = some .debtor
  /-- [s9] 원문: "물상보증인 소외 2 소유의 이 사건 연립" -/
  f2 : w.ownerB = some .surety
  /-- [s9] 원문: "1번 공동근저당권의 목적물" -/
  f3 : w.jointLien = some true

theorem holding (w : World) (hf : Findings w) : ¬ JuniorReachesOther w := by
  exact not_reaches_of_debtor_surety hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ownerA := some .debtor
    ownerB := some .surety
    jointLien := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2013Da207996
