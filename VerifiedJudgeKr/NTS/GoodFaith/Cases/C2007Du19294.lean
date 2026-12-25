import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2010-04-15 선고 2007두19294 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-04-15_2007두19294.md` (sha256 `74f5dd932ce6f1b5…`).
문장 대장: `docs/nts15/ledger/2007두19294.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2007Du19294

namespace I1

/-!
## 쟁점 2007두19294-1 — 보정용

법원의 결론: 원칙 위반이다
[s12] 원문: "원심의 위와 같은 사실인정과 이 사건 거래가 외화획득 거래로서 영세율이 적용되어 온 과세관행에 포섭될 수 있다고 본 결론은 정당한 것으로 수긍할 수 있다"

**미증명** (other): [순환] 의사표시와 일반적 수용이 다툼이고, 수긍은 "관행에 포섭될 수 있다"는 결론에 대한 것이다. 시정 전이라는 요건의 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "국세청은 1983년 이후 여러 차례에 걸쳐 질의에 대한 회신의 형식을 빌어" -/
  f1 : w.practiceGrounds = [.statement, .nonTaxation]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "영세율을 적용한다는 의사를 대외에 표시하여 왔고" -/
  a1 : w.showsIntent .statement
  /-- [s11] 원문: "신뢰하는 것이 무리가 아니라고 인정될 정도에 이르렀다고" -/
  a2 : w.acceptedBy .nonTaxation

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    practiceGrounds := [.statement, .nonTaxation]
    showsIntent := fun _ => True
    acceptedBy := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2007Du19294
