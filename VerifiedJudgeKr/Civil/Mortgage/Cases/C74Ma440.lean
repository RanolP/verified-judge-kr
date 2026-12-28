import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 1974-10-26 선고 74마440 (경매개시결정에대한이의)

원문: precedent-kr `민사/대법원/대법원_1974-10-26_74마440.md` (sha256 `6855e4e5a2ae0d77…`).
문장 대장: `docs/mort360/ledger/74마440.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C74Ma440

namespace I1

/-!
## 쟁점 74마440-1 — hold-out(사후 검증)

법원의 결론: 제364조의 제3취득자로서 소멸을 청구할 지위가 있다
[s7] 원문: "재항고인은 그 소유권을 취득한 제3자로서 본건 저당권자에게 대하여 담보된 채권을 변제하고 저당권의 소멸을 청구할 수 있는 자라 할 것이며"

이 판결이 스스로 세운 법리로 증명함: acquirer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "본건 부동산에 대한 소유권이전등기를 경유하여 그 소유권을 취득한 재항고인" -/
  f1 : w.party = some .acquirer

theorem holding (w : World) (hf : Findings w) : AcquirerStanding w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    party := some .acquirer }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C74Ma440
