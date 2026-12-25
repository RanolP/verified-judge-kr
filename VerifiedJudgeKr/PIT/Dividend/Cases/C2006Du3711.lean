import VerifiedJudgeKr.PIT.Dividend.Rules

/-!
# 대법원 2008-09-25 선고 2006두3711 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-09-25_2006두3711.md` (sha256 `689dcb9b9c041805…`).
문장 대장: `docs/pit17/ledger/2006두3711.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Dividend.Cases.C2006Du3711

namespace I1

/-!
## 쟁점 2006두3711-1 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s9] 원문: "원심의 위와 같은 사실인정과 판단은 옳고"

**미증명** (rule_gap): 다툼은 처분제한약정이 있는 주식도 취득 당시 시가로 평가하는지인데, 규칙에 처분제한 개념이 없어 사실만으로 목표가 성립해 버린다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 보유한 200만 주" -/
  f1 : w.holder = true
  /-- [s11] 원문: "매각대금 전부를 원고의 해당 사업연도 익금으로 귀속시킨" -/
  f2 : w.holderIsCorp = true
  /-- [s8] 원문: "그 주식을 소각하면서" -/
  f3 : w.event = some .reduction
  /-- [s8] 원문: "발행한 주식을 원고에게 285,714주" -/
  f4 : w.stockReceived = true
  /-- [s8] 원문: "2000. 7. 22." -/
  f5 : w.date = some 20000722

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.holderIsCorp = true ∧ w.event = some .reduction ∧ w.stockReceived = true ∧ Since w 19990101 ∧ Before w 20060209 := by
  refine ⟨hf.f2, hf.f3, hf.f4, Or.inl ⟨20000722, hf.f5, by decide⟩, Or.inl ⟨20000722, hf.f5, by decide⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    holder := true
    holderIsCorp := true
    event := some .reduction
    stockReceived := true
    date := some 20000722 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Dividend.Cases.C2006Du3711
