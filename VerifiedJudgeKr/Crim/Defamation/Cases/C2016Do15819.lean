import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2017-09-07 선고 2016도15819 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2017-09-07_2016도15819.md` (sha256 `efe26adace01be2e…`).
문장 대장: `docs/defamation/ledger/2016도15819.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2016Do15819

namespace I1

/-!
## 쟁점 2016도15819-1 — 검증용(사후 검증)

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s19] 원문: "결국, 피고인에게 이 사건 공소사실 기재와 같은 발언의 전파가능성에 관한 인식 및 용인의 의사가 있었다는 점이 증명되었다고 볼 수 없다고 판단한 원심은 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나 사실을 잘못 인정하거나 명예훼손죄에서의 공연성에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다."

**미증명** (no_facts): 공연성 외에 명예훼손 내용·위법성 조각 배척 등 유죄의 다른 요건을 말하는 구절이 파기환송 판결에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "기자인 공소외 1에게" -/
  f1 : w.reach = some .few
  /-- [s13] 원문: "기자인 공소외 1에게" -/
  f2 : w.toldTo = some .journalist

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "기사를 작성하도록 의도하였거나 이를 용인하는 내심의 의사가 있었다고 보는 것이 타당하다" -/
  a1 : w.spreadLikely

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .few
    toldTo := some .journalist
    spreadLikely := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2016Do15819
