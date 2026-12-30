import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2007-08-23 선고 2006도5041 (특정범죄가중처벌등에관한법률위반(조세)(일부인정된죄명:조세범처벌법위반)·특정경제범죄가중처벌등에관한법률위반(사기)(인정된죄명:식품위생법위반)·조세범처벌법위반·사문서위조·위조사문서행사)

원문: precedent-kr `형사/대법원/대법원_2007-08-23_2006도5041.md` (sha256 `36fa014c200e4c0a…`).
문장 대장: `docs/agg3/ledger/2006도5041.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2006Do5041

namespace I1

/-!
## 쟁점 2006도5041-1 — 보정용

법원의 결론: 액수나 죄수에 관한 그 밖의 판단만 했다
[s22] 원문: "조세포탈죄에 있어서의 ‘사기 기타 부정한 행위’에 해당한다고 판단하였다"

**미증명** (other): 법원은 피고인 1의 이자소득세 포탈이 사기 기타 부정한 행위에 해당한다고만 했고, 연간 포탈세액이 제8조 제1항의 기준액 이상인지(어느 연도가 어느 호인지)는 말하지 않았다. 연도별 세액도 적혀 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "특정범죄 가중처벌 등에 관한 법률 제8조가 규정하는 조세포탈죄" -/
  f1 : w.law = .tax
  /-- [s22] 원문: "조세포탈죄" -/
  f2 : w.base = some .taxEvasion
  /-- [s4] 원문: "대구고법 2006. 7. 13. 선고" -/
  f3 : w.lowerOn = some 20060713

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "원심의 이러한 사실인정과 판단은 옳은 것으로 수긍이 가고" -/
  a1 : w.baseCrime

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    lowerOn := some 20060713
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2006Do5041
