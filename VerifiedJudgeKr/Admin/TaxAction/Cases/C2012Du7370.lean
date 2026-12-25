import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 2014-03-13 선고 2012두7370 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-03-13_2012두7370.md` (sha256 `ce313f5bb9138d5e…`).
문장 대장: `docs/adm19/ledger/2012두7370.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C2012Du7370

namespace I1

/-!
## 쟁점 2012두7370-1 — 보정용

법원의 결론: 대상이 될 수 없어 소가 부적법하다
[s11] 원문: "감액경정처분인 2001년 귀속 종합소득세 805,892,032원이 항고소송의 대상이 되는 것은 아니다"

이 판결이 스스로 세운 법리로 증명함: decrease_not_target
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "위 감액경정처분에 대하여 다투면서" -/
  f1 : w.act = some (.determination .second)
  /-- [s10] 원문: "805,892,032원으로 감액경정" -/
  f2 : w.secondForm = some .correction
  /-- [s10] 원문: "합계 2,329,773,416원을 신고·납부" -/
  f3 : w.first.amount = some 2329773416
  /-- [s10] 원문: "805,892,032원으로 감액경정" -/
  f4 : w.second.amount = some 805892032

theorem holding (w : World) (hf : Findings w) : Barred w := by
  exact .decreaseItself hf.f1 hf.f2 (.amounts 2329773416 805892032 hf.f3 hf.f4 (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some (.determination .second)
    secondForm := some .correction
    first := { amount := some 2329773416 }
    second := { amount := some 805892032 } }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.TaxAction.Ledger.Cases.C2012Du7370
