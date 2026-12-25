import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2007-06-15 선고 2004도4573 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2007-06-15_2004도4573.md` (sha256 `0071488a2a4d99a2…`).
문장 대장: `docs/defamation/ledger/2004도4573.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2004Do4573

namespace I1

/-!
## 쟁점 2004도4573-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s28] 원문: "형법 제307조 제1항 소정의 명예훼손죄를 범하였다고 인정함으로써 명예훼손죄의 법리를 오해하여 판결에 영향을 미친 위법이 있다고 할 것이므로 이 점을 지적하는 피고인의 상고이유의 주장은 이유 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 무죄는 '사회적 평가를 저하시키는 내용이 아니다'라는 판단 하나로 닫힌다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "월간중앙 2003년 4월호에 게재" -/
  f1 : w.medium = some .magazine
  /-- [s19] 원문: "월간중앙 2003년 4월호에 게재" -/
  f2 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "부적절하게 깊이 관여한 것으로 평가할 수는 없을 것" -/
  a1 : ¬ w.defames
  /-- [s22] 원문: "사회적 가치 내지 평가를 저하시키는 내용이 아닌 이상" -/
  a2 : ¬ w.defames

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    medium := some .magazine
    reach := some .public
    defames := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004도4573-2 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s28] 원문: "형법 제307조 제1항 소정의 명예훼손죄를 범하였다고 인정함으로써 명예훼손죄의 법리를 오해하여 판결에 영향을 미친 위법이 있다고 할 것이므로 이 점을 지적하는 피고인의 상고이유의 주장은 이유 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 무죄는 '저하시키기에 충분한 구체적 사실의 적시가 아니다'라는 판단 하나로 닫힌다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "월간중앙 2003년 4월호에 게재한" -/
  f1 : w.medium = some .magazine
  /-- [s27] 원문: "월간중앙 2003년 4월호에 게재한" -/
  f2 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "중요문서를 소홀하게 관리하고 있다는 사실을 암시하는 내용이라고 보기는 어렵다" -/
  a1 : ¬ w.factStated
  /-- [s27] 원문: "사회적 가치나 평가를 저하시키기에 충분한 구체적인 사실을 적시한 것이라고 보기 어려움" -/
  a2 : ¬ w.defames

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    medium := some .magazine
    reach := some .public
    factStated := False
    defames := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2004Do4573
