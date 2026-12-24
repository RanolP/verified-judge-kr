import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1993-09-24 선고 93누517 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-09-24_93누517.md` (sha256 `79cb08db9fb0d37c…`).
문장 대장: `docs/nts15/ledger/93누517.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C93Nu517

namespace I1

/-!
## 쟁점 93누517-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s13] 원문: "법리오해 등의 위법이 있다고도 할 수 없다"

**미증명** (rule_gap): 법원은 처분의 동일성 안에서 처분사유를 주장할 수 있고 개정 전 규정으로도 투기거래라는 법리(s13)로 답했다. 처분사유 변경 법리가 규칙에 없고, 개정 전 훈령의 시행일 구절도 없다.
-/

end I1

namespace I2

/-!
## 쟁점 93누517-2 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s17] 원문: "신의성실의 원칙이나 금반언의 원칙에 위배되는 것이라고는 볼 수 없다"

**미증명** (other): [순환-B] 판단 하나가 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "위 소외 4에게 증여세를 부과하여" -/
  f1 : w.reliedActs = [.other]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "상반된 입장을 취하였다는 이유만으로 명의신탁자에 대한 양도소득세부과처분이 신의성실의 원칙이나 금반언의 원칙에 위배되는 것이라고는 볼 수 없다" -/
  a1 : ¬ w.expressesView .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.other] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.GoodFaith.Cases.C93Nu517
