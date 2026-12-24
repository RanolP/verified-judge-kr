import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 1983-04-26 선고 83누55 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-04-26_83누55.md` (sha256 `8f5c70af629ab740…`).
문장 대장: `docs/ntc9/ledger/83누55.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C83Nu55

namespace I1

/-!
## 쟁점 83누55-1 — hold-out(사후 검증)

법원의 결론: 그 고지 하자를 이유로는 처분이 취소·무효가 되지 않는다
[s11] 원문: "당연무효하다고는 볼 수 없다고 한 원심판단은 정당하고"

**미증명** (other): 산출근거 누락이 당연무효 사유인지가 쟁점이다. 이 판결의 문장(s10)은 "이 사건 양도소득세를 …누락시킨 경우라면"이라는 이 사건에 대한 판단이라 일반 법리로 쓰면 순환이다. 87누545의 법리는 공동상속인 상속세 고지에 관한 것이라 넓혀 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 양도소득세를 부과함에 있어" -/
  f1 : w.tax = some .income
  /-- [s11] 원문: "세액산출근거가 누락된 납세고지서에 의한 이 사건 부과처분" -/
  f2 : .basis ∈ w.missing

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .income
    missing := [.basis] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C83Nu55
