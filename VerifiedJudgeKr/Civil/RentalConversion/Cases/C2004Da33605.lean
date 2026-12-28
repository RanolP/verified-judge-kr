import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2004-12-10 선고 2004다33605 (소유권이전등기등)

원문: precedent-kr `민사/대법원/대법원_2004-12-10_2004다33605.md` (sha256 `235496d4127d05b8…`).
문장 대장: `docs/rent21/ledger/2004다33605.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2004Da33605

namespace I1

/-!
## 쟁점 2004다33605-1 — 검증용(사후 검증)

법원의 결론: 산정기준 초과를 이유로 무효가 되지 않는다
[s15] 원문: "그 가격이 지나치게 높아서 임차인의 우선분양권을 사실상 박탈하는 것과 같은 정도에 이르렀다고 할 수 없으므로 위 합의의 사법적 효력을 부인할 수는 없는 것인바"

**미증명** (rule_conflict): 법원은 산정기준을 다소 초과해도 가격이 지나치게 높아 우선분양권을 사실상 박탈하는 정도가 아니면 합의가 유효하다고 했다. 규칙은 2009다97079의 법리(산정기준은 강행법규, 초과 범위에서 무효)를 따라 초과가 있으면 무효 쪽이고, '지나치게 높은 경우만 무효'라는 옛 기준이 없다. 초과했다는 판단에 전용면적 85제곱미터 이하와 우선 분양전환 매수인이라는 사실이 더해지면 규칙은 ExcessVoid를 낸다. 다만 그 두 사실은 판결문에 구절이 없어(평형만 적힘) 반대 결론까지 증명되지는 않는다. 이 판결의 견해는 2009다97079 전원합의체 판결이 배치되는 범위에서 변경했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "공공건설임대아파트(19평형, 24평형)" -/
  f1 : w.publicBuilt = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "건설교통부 중재기준에 의하여 산정한 분양전환가격을 다소 초과하기는 하였으나" -/
  a1 : w.exceedsJudged

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    exceedsJudged := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RentalConversion.Cases.C2004Da33605
