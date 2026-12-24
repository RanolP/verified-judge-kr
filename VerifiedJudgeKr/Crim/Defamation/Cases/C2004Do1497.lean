import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2004-05-28 선고 2004도1497 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2004-05-28_2004도1497.md` (sha256 `e977a88bd33f5e1e…`).
문장 대장: `docs/defamation/ledger/2004도1497.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2004Do1497

namespace I1

/-!
## 쟁점 2004도1497-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s29] 원문: "형법 제310조 소정의 오로지 공공의 이익에 관한 때에 해당한다고 할 수는 없다고 판단하였는바, 기록과 위에서 본 법리에 비추어 살펴보면, 원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 가고, 거기에 주장과 같은 법리오해의 위법이 있음을 찾아볼 수 없다."

**미증명** (no_facts): 제310조·제20조를 배척한 판단만 있고 특정·저하 내용·고의를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "국회의원이나 언론사, 다른 제약회사 등 11곳의 홈페이지에 게재" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s29] 원문: "오로지 공공의 이익에 관한 때에 해당한다고 할 수는 없다" -/
  a1 : ¬ w.publicInterest
  /-- [s34] 원문: "사회상규에 위배되지 아니하는 정당행위로 볼 수 없다" -/
  a2 : ¬ w.socialNormOk

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    publicInterest := False
    socialNormOk := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2004Do1497
