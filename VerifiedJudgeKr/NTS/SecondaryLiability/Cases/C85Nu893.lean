import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1986-11-11 선고 85누893 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-11-11_85누893.md` (sha256 `afaf1e7cdd68ba1c…`).
문장 대장: `docs/nts39/ledger/85누893.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C85Nu893

namespace I1

/-!
## 쟁점 85누893-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s14] 원문: "원고는 소외 회사에게 부과되거나 소외 회사가 납부할 국세 등에 대하여 제2차 납세의무를 진다고 할 수 없을 것이다."
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "원심이 확정한 바와 같이 원고가 소외 홍진건업주식회사로부터 건설설비면허만을 양수받았을 뿐이고, 그외의 소외 회사의 사업에 관한 권리는 일체 승계하지 아니하였다면 원고는 소외 회사에게 부과되거나 소외 회사가 납부할 국세 등에 대하여 제2차 납세의무를 진다고 할 수 없을 것이다" -/
  a1 : ¬ w.comprehensive

theorem holding (w : World) (ha : Assessments w) : ¬ Liable41 w := by
  exact not_liable41_of_not_comprehensive w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C85Nu893
