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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "1/4분기 상여금은 지급일이 1982.4.30." -/
  f1 : w.item = Item.cost
  /-- [s16] 원문: "원고법인의 1982.사업년도는 1982.1.1.부터" -/
  f2 : w.yStart = some 19820101
  /-- [s16] 원문: "1982.1.1.부터 같은 해 3.31.까지" -/
  f3 : w.yEnd = some 19820331
  /-- [s17] 원문: "손금부인을 한 피고의 조처" -/
  f4 : w.disp = false
  /-- [s16] 원문: "1982.3.31. 당시 로서는 경과일수에 해당하는 상여금의 액수는 물론 같은해 4.30.에 지급될 전체 상여금의 액수조차 확정되어 있지 않았다" -/
  f5 : ∃ d, w.obligationDate = some d ∧ 19820331 < d

theorem holding (w : World) (hf : Findings w) : Upheld w := by
  obtain ⟨d, hd, h⟩ := hf.f5
  exact Or.inr ⟨hf.f4, Or.inl ⟨d, Ref.cost d hf.f1 hd, Or.inr ⟨_, hf.f3, h⟩⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.cost
    yStart := some 19820101
    yEnd := some 19820331
    disp := false
    obligationDate := some 19820430 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C88Nu6412
