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

이 판결이 스스로 세운 법리로 증명함: severance_full
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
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
  /-- [원심 대구지방법원 2012-07-11 선고 2012나2710 · a48] 원문: "개정된 최저임금법이 시행되기 전 구 임금기준에 따라 계산하면 2,230,769원"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실 등으로 인정했다. 상고이유는 퇴직금의 감액 여부·정도만 다투었고 이 법원의 파기 이유도 감액뿐이다. -/
  f5 : w.severanceByPaid = some 2230769
  /-- [원심 대구지방법원 2012-07-11 선고 2012나2710 · a48] 원문: "개정된 최저임금법 시행 후 최저임금을 적용하여 계산하면 14,942,417원"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실 등으로 인정했다. 상고이유는 퇴직금의 감액 여부·정도만 다투었고 이 법원의 파기 이유도 감액뿐이다. -/
  f6 : w.severanceByLaw = some 14942417
  /-- [s13] 원문: "망인이 지급받을 퇴직금의 액수를 위와 같이 산정한 금액의 65%로 정함이 상당하다고 판단" -/
  f7 : w.severancePct = some 65
  /-- [s13] 원문: "위 조항 시행 전후에 퇴직한 근로자들 사이의 퇴직금 액수의 형평성, 망인이 기존에 납입한 운송수입금의 액수 등 그 판시와 같은 사정을 이유로" -/
  f8 : w.cutForEquity = some true

theorem holding (w : World) (hf : Findings w) : SeveranceCutWrong w := by
  exact ⟨⟨hf.f1, _, _, hf.f2, hf.f3, by decide⟩, hf.f8, _, _, _, hf.f5, hf.f6, hf.f7, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .city
    workFrom := some 20100825
    workTo := some 20101124
    severanceByPaid := some 2230769
    severanceByLaw := some 14942417
    severancePct := some 65
    cutForEquity := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.MinimumWage.Cases.C2012Da70388
