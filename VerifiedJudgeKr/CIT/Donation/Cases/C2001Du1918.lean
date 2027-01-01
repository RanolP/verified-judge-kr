import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 2002-11-13 선고 2001두1918 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-11-13_2001두1918.md` (sha256 `1ff212ff528b18f0…`).
문장 대장: `docs/cit25/ledger/2001두1918.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C2001Du1918

namespace I1

/-!
## 쟁점 2001두1918-1 — 보정용

법원의 결론: 처분이 옳다(쟁점 부분)
[s11] 원문: "원심의 위와 같은 사실인정 및 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: approval_condition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고는 위 승인조건에 따라 도로를 개설하고, 1995. 12. 15. 도로관리청인 부산광역시 부산진구청장에게 부산 부산진구 (주소 2 생략) 외 6필지 1,420㎡(이하 '이 사건 도로'라고 한다)를 기부채납한 다음" -/
  f1 : w.contributionAsApprovalCondition = true
  /-- [s10] 원문: "원고의 부담으로 단지 북측의 폭 8m, 길이 79m의 계획도로 및 폭 15m의 계획도로에 저촉되는 부분을 도로로 개설하고, 이에 따라 개설된 계획도로와 단지 서측의 폭 8m의 계획도로에 편입되는 부지를 도로관리청에 기부채납하여야 한다" -/
  f2 : w.contributedFromProject = true

theorem holding (w : World) (hf : Findings w) : NotDonation w := by
  exact .approvalCondition hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    contributionAsApprovalCondition := true
    contributedFromProject := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Donation.Cases.C2001Du1918
