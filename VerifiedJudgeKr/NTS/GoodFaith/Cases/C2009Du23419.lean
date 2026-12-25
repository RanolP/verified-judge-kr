import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2010-09-09 선고 2009두23419 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-09-09_2009두23419.md` (sha256 `805421dc01a2e27f…`).
문장 대장: `docs/nts15/ledger/2009두23419.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2009Du23419

namespace I1

/-!
## 쟁점 2009두23419-1 — 보정용

법원의 결론: 원칙 위반이다
[s22] 원문: "원심의 위와 같은 사실인정과 판단은 모두 정당한 것으로 수긍할 수 있고"

**미증명** (other): [순환] 의사표시와 일반적 수용이라는 관행 성립 요건 판단 자체가 다툼이다. 판단 둘을 받으면 규칙은 묶기만 한다. 관행 시정 전이라는 점을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "원고도 이러한 관행을 신뢰하여 이 사건 주택을 매수한" -/
  f1 : w.actMotive = some .reliance
  /-- [s20] 원문: "공부상 등재된 전유 부분의 면적을 과세자료로 삼아 왔고" -/
  f2 : w.practiceGrounds = [.other]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "발코니 부분의 면적은 공동주택의 전용면적에 포함시키지 않는다는 의사를 대외에 묵시적으로 표시한" -/
  a1 : w.showsIntent .other
  /-- [s20] 원문: "납세자가 그와 같은 관행을 신뢰하는 것이 무리가 아니라고 인정될 정도에 이르렀다" -/
  a2 : w.acceptedBy .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actMotive := some .reliance
    practiceGrounds := [.other]
    showsIntent := fun _ => True
    acceptedBy := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2009Du23419
