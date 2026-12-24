import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1987-09-08 선고 87누516 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-09-08_87누516.md` (sha256 `969bccdf43168862…`).
문장 대장: `docs/pit88/ledger/87누516.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C87Nu516

namespace I1

/-!
## 쟁점 87누516-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s10] 원문: "볼 수 없다고 판시한 것은 정당"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "공유물분할에 따른 것" -/
  f1 : w.form = some .coOwnedPartition

theorem holding (w : World) (hf : Findings w) : w.excessSettled = false → ¬ Transfer w := by
  intro h; simp [Transfer, TransferPre2011, TransferMet, InScope, Onerous, BurdenedDebtPart, Undone, VoidDefeats, TrustDefeats, h, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .coOwnedPartition }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 87누516-2 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s10] 원문: "볼 수 없다고 판시한 것은 정당"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "그 명의만을 원고앞으로 하여 두었다가 다시 위 변성금의 소유로 환원시킨 것" -/
  f1 : w.form = some .trustReturn

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w := by
  simp [Transfer, TransferPre2011, TransferMet, InScope, Onerous, BurdenedDebtPart, Undone, VoidDefeats, TrustDefeats, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .trustReturn }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Transfer.Cases.C87Nu516
