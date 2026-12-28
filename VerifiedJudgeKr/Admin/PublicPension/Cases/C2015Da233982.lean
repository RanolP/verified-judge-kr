import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2017-03-09 선고 2015다233982 (부당이득반환)

원문: precedent-kr `민사/대법원/대법원_2017-03-09_2015다233982.md` (sha256 `f4e39ecffafd0653…`).
원심: 수원지방법원 2015-08-19 선고 2014나49323, precedent-kr `민사/하급심/수원지방법원_2015-08-19_2014나49323.md` (sha256 `0b886bc82f7a65e7…`).
문장 대장: `docs/opens65/ledger/2015다233982.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2015Da233982

namespace I1

/-!
## 쟁점 2015다233982-1 — 보정용

법원의 결론: 결론을 내지 않았다
[s23] 원문: "보다 현저히 우월하다고 단정하기 어렵다"

**미증명** (court_undetermined): 대법원은 소급효를 인정할 요청이 현저히 우월하다고 단정하기 어렵다며 심리미진 등으로 파기환송했을 뿐, 감액할 수 있는지 결론을 내지 않았다. 감액 가능으로 읽더라도 다툰 평가인 stabilityPrevails를 전제로 받아야 해서 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고는 사립학교 교원으로 재직하다가" -/
  f1 : w.scheme = some .school
  /-- [s13] 원문: "원고는 사립학교 교원으로 재직하다가" -/
  f2 : w.schoolRole = some .teacher
  /-- [s13] 원문: "2009. 8. 31. 의원면직으로 퇴직하였다" -/
  f3 : w.exit = some (.actual 20090831)
  /-- [s13] 원문: "집행유예의 형을 선고받았고" -/
  f4 : w.penalty = some .imprisonment
  /-- [s23] 원문: "원고는 재직 중 고의범으로 유죄판결이 확정된 점" -/
  f5 : w.crimes = some [⟨.inService, .intent, false⟩]
  /-- [s23] 원문: "유죄판결이 확정된 점" -/
  f6 : w.final = some true
  /-- [s18] 원문: "개정 공무원연금법과 이 사건 부칙조항에 따라 원고에 대하여" -/
  f7 : w.reason = some .sentence
  /-- [s16] 원문: "2009. 9.경 퇴직수당과 퇴직일시금을 지급하였다" -/
  f8 : w.pay = some .lump
  /-- [s16] 원문: "2009. 9.경 퇴직수당과 퇴직일시금을 지급하였다" -/
  f9 : w.dueFrom = some 200909
  /-- [s16] 원문: "2009. 9.경 퇴직수당과 퇴직일시금을 지급하였다" -/
  f10 : w.dueTo = some (.until_ 200909)
  /-- [s21] 원문: "그 후에 같은 이유로 제소된 일반 사건인 이 사건" -/
  f11 : w.suitStage = some .later

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scheme := some .school
    schoolRole := some .teacher
    exit := some (.actual 20090831)
    penalty := some .imprisonment
    crimes := some [⟨.inService, .intent, false⟩]
    final := some true
    reason := some .sentence
    pay := some .lump
    dueFrom := some 200909
    dueTo := some (.until_ 200909)
    suitStage := some .later }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2015Da233982
