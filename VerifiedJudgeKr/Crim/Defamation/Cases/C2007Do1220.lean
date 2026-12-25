import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2008-10-09 선고 2007도1220 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2008-10-09_2007도1220.md` (sha256 `ef814a386ef494c8…`).
문장 대장: `docs/defamation/ledger/2007도1220.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2007Do1220

namespace I1

/-!
## 쟁점 2007도1220-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s19] 원문: "위와 같이 직권으로 판단하지 아니하고 무죄를 선고한 원심판결에 어떠한 잘못이 있다고 보기 어렵다."

**미증명** (rule_gap): [판단만으로 닫힘] 허위 증명 부족과 '의견' 판단만으로 닫힌다. 제1항 죄는 직권 판단하지 않아도 위법이 아니라고 했을 뿐 판단하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1,200여 명의 학생들이 모인 가운데" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "합리적인 의심의 여지가 없을 정도로 입증이 되었다고 볼 수 없다" -/
  a1 : ¬ w.falsityProven
  /-- [s16] 원문: "피고인이 사실을 적시한 것으로 보기 어렵다" -/
  a2 : ¬ w.factStated

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    falsityProven := False
    factStated := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2007Do1220
