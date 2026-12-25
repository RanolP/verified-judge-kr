import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2008-10-23 선고 2008도6515 (상해·명예훼손)

원문: precedent-kr `형사/대법원/대법원_2008-10-23_2008도6515.md` (sha256 `8910a90d684c539a…`).
문장 대장: `docs/defamation/ledger/2008도6515.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2008Do6515

namespace I1

/-!
## 쟁점 2008도6515-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s26] 원문: "명예훼손죄의 구성요건인 ‘공연성’을 충족한다고 할 것이다."

**미증명** (no_facts): 공연성 외에 특정·명예훼손 내용·위법성조각 배척 등 유죄의 다른 요건을 말하는 구절이 파기환송 판결에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "공소외 1에게 팩스로 전송한 사실" -/
  f1 : w.reach = some .few

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "전파될 가능성에 대한 인식이 있었음은 물론이고 내심으로도 전파가능성을 용인하고 있었다고 봄이 상당" -/
  a1 : w.spreadLikely

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .few
    spreadLikely := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 2008도6515-3 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s39] 원문: "정당한 것으로 수긍이 가고"

**미증명** (rule_gap): [판단만으로 닫힘] 확인답변의 '사실 적시'·'범의' 부정 판단만으로 닫힌다. 발언 자체는 '했다 하더라도'의 가정형이다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s39] 원문: "명예훼손죄에서 말하는 사실의 적시라고 할 수 없고" -/
  a1 : ¬ w.factStated
  /-- [s39] 원문: "명예훼손의 범의도 인정할 수 없다" -/
  a2 : ¬ w.intent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    factStated := False
    intent := False }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Crim.DefamationLedger.Cases.C2008Do6515
