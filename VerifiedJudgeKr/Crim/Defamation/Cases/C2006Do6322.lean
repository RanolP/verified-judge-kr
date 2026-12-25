import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2007-07-13 선고 2006도6322 (출판물에의한명예훼손)

원문: precedent-kr `형사/대법원/대법원_2007-07-13_2006도6322.md` (sha256 `52b89d25e29d8fb4…`).
문장 대장: `docs/defamation/ledger/2006도6322.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2006Do6322

namespace I1

/-!
## 쟁점 2006도6322-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s25] 원문: "정당한 것으로 수긍이 가고, 거기에 상고이유의 주장과 같이 재판에 영향을 미친 채증법칙 위반으로 인한 사실오인, 출판물에 의한 명예훼손죄의 성립에 관한 법리오해 등의 위법이 있다고 할 수 없다."

**미증명** (no_facts): 공공의 이익이 아니라는 판단, 허위 인식, 고의, 특정, 정당행위 부정을 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "일간신문에 그 판시와 기재와 같은 신문광고를 게재" -/
  f1 : w.medium = some .newspaper
  /-- [s24] 원문: "일간신문에 그 판시와 기재와 같은 신문광고를 게재" -/
  f2 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (5개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "단순한 의견의 표명이 아니라 구체적으로 사실을 적시한 것" -/
  a1 : w.factStated
  /-- [s25] 원문: "사회적 평가를 저하시키는 기재 내용이 포함" -/
  a2 : w.defames
  /-- [s25] 원문: "객관적 사실에 배치되는 것으로서 허위" -/
  a3 : ¬ w.mainPartTrue
  /-- [s25] 원문: "객관적 사실에 배치되는 것으로서 허위" -/
  a4 : w.falsityProven
  /-- [s25] 원문: "피해자를 비방할 목적이 있었다" -/
  a5 : w.slanderPurpose

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    medium := some .newspaper
    reach := some .public
    factStated := True
    defames := True
    mainPartTrue := False
    falsityProven := True
    slanderPurpose := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2006Do6322
