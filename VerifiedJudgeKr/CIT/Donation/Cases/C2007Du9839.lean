import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 2010-02-25 선고 2007두9839 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-02-25_2007두9839.md` (sha256 `6bd4b421acc72e01…`).
문장 대장: `docs/cit25/ledger/2007두9839.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C2007Du9839

namespace I1

/-!
## 쟁점 2007두9839-1 — 보정용

법원의 결론: 처분이 그르다(쟁점 부분)
[s11] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있다"
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이 사건 비상장주식을 그 취득가액으로 매입한 데에 정당한 사유가 있다" -/
  a1 : w.justified

theorem holding (w : World) (ha : Assessments w) : NotDonation w := by
  exact .justified ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    justified := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Donation.Cases.C2007Du9839
