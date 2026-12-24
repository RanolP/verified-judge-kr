import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 2006-09-08 선고 2004두3724 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-09-08_2004두3724.md` (sha256 `1a1ae73eaf5a7ee1…`).
문장 대장: `docs/cit25/ledger/2004두3724.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C2004Du3724

namespace I2

/-!
## 쟁점 2004두3724-2 — 보정용

법원의 결론: 처분이 옳다(쟁점 부분)
[s22] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (rule_gap): 접대비 여부를 가르는 '친목을 두텁게 하여 거래관계를 원활히 한다'는 목적 판단은 접대비 정의의 요건 그대로다. 이를 전제로 받으면 다툼이 된 성격 규정을 받는 것이고, 인정사실에서 그 목적을 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "제공 상대방이 불특정다수인이 아니라 사업에 관련 있는 자들이고" -/
  f1 : w.toBusinessContacts = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "사업관계자들과의 사이에 친목을 두텁게 하여 거래관계의 원활한 진행을 도모하는 데 있는 것" -/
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

end I2

namespace I3

/-!
## 쟁점 2004두3724-3 — 보정용

법원의 결론: 처분이 옳다(쟁점 부분)
[s26] 원문: "원심의 이러한 사실인정 및 판단은 정당하고"

**미증명** (no_facts): 접대비의 요건인 상대방(사업 관련자)과 지출 목적(친목)에 관한 인정 문장이 없다. s26은 작업일지 미기재, 음식점·주점 지출, 건수·건당 규모만 말한다(전문 확인).
-/

end I3

end VJK.CIT.Donation.Cases.C2004Du3724
