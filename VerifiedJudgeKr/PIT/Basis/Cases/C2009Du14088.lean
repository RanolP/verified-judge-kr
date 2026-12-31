import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2011-05-26 선고 2009두14088 (양도 소득세 과세 표준 과세액의 경정)

원문: precedent-kr `세무/대법원/대법원_2011-05-26_2009두14088.md` (sha256 `eecb8a856f8fc382…`).
문장 대장: `docs/pit96/ledger/2009두14088.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C2009Du14088

namespace I1

/-!
## 쟁점 2009두14088-1 — 보정용

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s24] 원문: "이 사건 양도가 이 사건 과세특례규정의 적용대상이 아니라고 할 것임에도"

이 판결이 스스로 세운 법리로 증명함: owner_operator
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "2006. 12. 7. 그 잔대금을 지급받음으로써 이 사건 각 토지를 양도" -/
  f1 : w.transferDate = some 20061207
  /-- [s23] 원문: "소외 회사는 2006. 12. 22. 마포구청장에게 합정1구역 도시환경정비사업 시행인가신청을 하였고" -/
  f2 : w.project = some .ownerRenewal
  /-- [s23] 원문: "마포구청장은 2007. 5. 25. 소외 회사를 사업시행자로 하는 도시환경정비구역 사업시행인가를 한 사실" -/
  f3 : w.operatorFixed = some 20070525

theorem holding (w : World) (hf : Findings w) : ¬ Special85 w := by
  intro ⟨_, _, _, hs, _⟩
  simp only [SoldToOperator, hf.f2] at hs
  obtain ⟨o, t, ho, ht, h⟩ := hs
  rw [hf.f3] at ho; rw [hf.f1] at ht
  cases ho; cases ht; omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 20061207
    project := some .ownerRenewal
    operatorFixed := some 20070525 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C2009Du14088
