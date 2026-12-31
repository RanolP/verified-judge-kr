import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1989-11-14 선고 88누6412 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-11-14_88누6412.md` (sha256 `30747f0cd462112b…`).
문장 대장: `docs/cit40/ledger/88누6412.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C88Nu6412

namespace I2

/-!
## 쟁점 88누6412-2 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다
[s17] 원문: "손금부인을 한 피고의 조처를 정당하다고 판단한 것은 옳고"

이 판결이 스스로 세운 법리로 증명함: accruedBonus
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "손금부인을 한 피고의 조처" -/
  f1 : w.disp = false
  /-- [s16] 원문: "1/4분기 상여금은 지급일이 1982.4.30." -/
  f2 : w.item = Item.cost
  /-- [s16] 원문: "1982.1.1.부터 같은 해 3.31.까지" -/
  f3 : w.yEnd = some 19820331
  /-- [s16] 원문: "위 상여금은 같은해 4.15.의 임금인상을 거쳐 인상된 임금에 의하여 지불받기로 되어 있어" -/
  f4 : w.amountFixedOn = some 19820415

theorem holding (w : World) (hf : Findings w) : UpheldX w := by
  exact Or.inr ⟨hf.f1, Or.inr (.amountLater _ hf.f2 hf.f4 ⟨_, hf.f3, by decide⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := false
    item := .cost
    yEnd := some 19820331
    amountFixedOn := some 19820415 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C88Nu6412
