import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1998-06-26 선고 97누18097 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-06-26_97누18097.md` (sha256 `aa0e167940f5d075…`).
문장 대장: `docs/nts15/ledger/97누18097.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C97Nu18097

namespace I1

/-!
## 쟁점 97누18097-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s16] 원문: "원심판결은 정당하고"

**미증명** (other): [순환-B] 유권해석을 믿고 행위했는지가 다툼이고 그 판단 하나가 결론이다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "그 매매계약서를 수사기관에 잘못 제출하였다고 볼 수도 없다" -/
  a1 : ¬ w.actMotive = some .reliance

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 97누18097-2 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s19] 원문: "과세관행이 있음을 인정할 아무런 증거가 없다고 판단한 것은 정당하고"

**미증명** (no_facts): 주장한 관행은 "인정할 아무런 증거가 없다"(s19). 증거 없음을 반대 사실로 바꾸지 않는다.
-/

end I2

end VJK.NTS.GoodFaith.Cases.C97Nu18097
