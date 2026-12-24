import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 1987-07-21 선고 87누108 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-07-21_87누108.md` (sha256 `21d183b51b9c6e06…`).
문장 대장: `docs/cit25/ledger/87누108.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C87Nu108

namespace I1

/-!
## 쟁점 87누108-1 — hold-out(사후 검증)

법원의 결론: 처분이 옳다(쟁점 부분)
[s15] 원문: "피고의 이 사건과 세처분이 적법하다고 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "매립면허시의 조건에 따라 기부채납의 형식으로 국가에 귀속된 것" -/
  f1 : w.contributionAsApprovalCondition = true

theorem holding (w : World) (hf : Findings w) : NotDonation w := by
  exact .approvalCondition hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    contributionAsApprovalCondition := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Donation.Cases.C87Nu108
