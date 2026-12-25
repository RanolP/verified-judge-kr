import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 2008-07-10 선고 2006두1098 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-07-10_2006두1098.md` (sha256 `9b2c6ec91442be57…`).
문장 대장: `docs/cit25/ledger/2006두1098.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C2006Du1098

namespace I1

/-!
## 쟁점 2006두1098-1 — 보정용

법원의 결론: 처분이 옳다(쟁점 부분)
[s17] 원문: "위와 같은 원심의 판단은 정당하고"

**미증명** (rule_gap): 접대비 여부를 가르는 '친목을 두텁게 하여 거래관계를 원활히 한다'는 목적 판단은 접대비 정의의 요건 그대로다. 이를 전제로 받으면 다툼이 된 성격 규정을 받는 것이고, 인정사실에서 그 목적을 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "원고와 거래가 있는 모든 지국 및 그 직원들" -/
  f1 : w.toBusinessContacts = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "지국 직원들의 노고를 치하하고 사기를 진작하여 친목을 두텁게 함으로써 원고와의 거래관계를 보다 원활하게 진행하기 위한 데에 있는 점" -/
  a1 : w.aimGoodwill

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.toBusinessContacts = true := by
  exact hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    toBusinessContacts := true
    aimGoodwill := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Donation.Cases.C2006Du1098
