import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2004-09-24 선고 2003두10350 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-09-24_2003두10350.md` (sha256 `25d7ae6dc4668f8a…`).
문장 대장: `docs/pit96/ledger/2003두10350.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C2003Du10350

namespace I1

/-!
## 쟁점 2003두10350-1 — 보정용

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s19] 원문: "이러한 원심의 판단은 옳은 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 부동산을 2000. 3. 6.에 양도한 뒤" -/
  f1 : w.transferDate = some 20000306
  /-- [s15] 원문: "위 양도가액은 신고한 대로 인정하면서" -/
  f2 : w.transferUsed = some .actual
  /-- [s18] 원문: "환산한 가액으로 하여 양도차익을 산정하고 양도소득과세표준과 세액을 경정한" -/
  f3 : w.acqUsed = some .converted

theorem holding (w : World) (hf : Findings w) : PairOk w := by
  exact ⟨by simp [LawHas, Has, hf.f1], Or.inl ⟨Or.inl hf.f2, Or.inr (Or.inr (Or.inr hf.f3))⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 20000306
    transferUsed := some .actual
    acqUsed := some .converted }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C2003Du10350
