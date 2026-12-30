import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2014-10-27 선고 2012다70388 (퇴직금)

원문: precedent-kr `민사/대법원/대법원_2014-10-27_2012다70388.md` (sha256 `c299334a72d513c1…`).
원심: 대구지방법원 2012-07-11 선고 2012나2710, precedent-kr `민사/하급심/대구지방법원_2012-07-11_2012나2710.md` (sha256 `9b9023330b29803e…`).
문장 대장: `docs/minwage6/ledger/2012다70388.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2012Da70388

namespace I1

/-!
## 쟁점 2012다70388-1 — 검증용(사후 검증)

법원의 결론: 그 밖의 결론(규칙에 목표가 없다)
[s14] 원문: "이 사건 조항에 따른 최저임금을 평균임금으로 하여 산정한 퇴직금을 지급할 의무가 있다고 할 것이고"

**미증명** (rule_gap): 미달액을 포함한 평균임금으로 퇴직금을 산정해야 하고 형평을 이유로 감액할 수 없다는 법리가 규칙에 없다(퇴직금은 이 영역의 규칙 밖이다). 평균임금 산정기간 전부에 특례조항이 적용되고 시간급 최저임금액이 4,110원이라는 것까지 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [원심 대구지방법원 2012-07-11 선고 2012나2710 · a21] 원문: "택시기사로 입사하였다"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실 등으로 인정했다. 상고이유는 퇴직금의 감액 여부·정도만 다투었고 이 법원의 파기 이유도 감액뿐이다. -/
  f1 : w.taxi = some true
  /-- [s13] 원문: "이 사건 조항이 피고의 사업장 소재지인 구미시에서 시행된 2010. 7. 1." -/
  f2 : w.region = some .city
  /-- [원심 대구지방법원 2012-07-11 선고 2012나2710 · a31] 원문: "(2010.8.25.~8.31.)"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실 등으로 인정했다. 상고이유는 퇴직금의 감액 여부·정도만 다투었고 이 법원의 파기 이유도 감액뿐이다. -/
  f3 : w.workFrom = some 20100825
  /-- [s13] 원문: "2010. 7. 1. 이후인 같은 해 11. 24. 퇴직한" -/
  f4 : w.workTo = some 20101124

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : TaxiRule w ∧ RateIs w 4110 := by
  exact ⟨⟨hf.f1, _, _, hf.f2, hf.f3, by decide⟩, Or.inl ⟨_, _, hf.f3, hf.f4, by decide, by decide, rfl, rfl⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .city
    workFrom := some 20100825
    workTo := some 20101124 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.MinimumWage.Cases.C2012Da70388
