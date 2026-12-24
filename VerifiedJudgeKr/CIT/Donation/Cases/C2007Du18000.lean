import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 2010-06-24 선고 2007두18000 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-06-24_2007두18000.md` (sha256 `f5d4c78ff974573b…`).
문장 대장: `docs/cit25/ledger/2007두18000.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C2007Du18000

namespace I1

/-!
## 쟁점 2007두18000-1 — 보정용

법원의 결론: 처분이 그르다(쟁점 부분)
[s12] 원문: "정당한 것으로 수긍할 수 있고"

**미증명** (other): 다툼은 1건당 30,000원 이하 취재비가 접대비인가이다. 원심의 '취재활동에 통상 소요되는 비용의 한도액'은 접대비가 아니라는 결론을 달리 적은 것이어서 받으면 순환이고, 금액 기준을 접대비 부정으로 잇는 조문·법리 규칙이 없다.
-/

end I1

namespace I2

/-!
## 쟁점 2007두18000-2 — 보정용

법원의 결론: 대법원이 가리지 않음
[s16] 원문: "판단에는 접대비에 관한 법리를 오해하여"

**미증명** (court_undetermined): 30,000원 초과 취재비는 개별적으로 따져야 한다며 파기환송했고 접대비 해당 여부를 정하지 않았다.
-/

end I2

namespace I3

/-!
## 쟁점 2007두18000-3 — 보정용

법원의 결론: 처분이 옳다(쟁점 부분)
[s19] 원문: "접대비에 해당하지 않는다고 판단한 부분은 정당한 것으로 수긍할 수 있으나"

**미증명** (rule_gap): 접대비 여부를 가르는 '친목을 두텁게 하여 거래관계를 원활히 한다'는 목적 판단은 접대비 정의의 요건 그대로다. 이를 전제로 받으면 다툼이 된 성격 규정을 받는 것이고, 인정사실에서 그 목적을 끌어내는 규칙은 없다. 여러 종류의 지출을 한데 묶은 쟁점이기도 하다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "원고가 사업과 관련 있는 자들" -/
  f1 : w.toBusinessContacts = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "친목을 두텁게 하여 그들과의 거래관계의 원활한 진행을 도모하기 위하여 지출된 비용" -/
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

end I3

namespace I4

/-!
## 쟁점 2007두18000-4 — 보정용

법원의 결론: 처분이 그르다(쟁점 부분)
[s19] 원문: "접대비에 해당하지 않는다고 판단한 부분은 정당한 것으로 수긍할 수 있으나"

**미증명** (other): 다툼은 진행요원·심사위원 다과·음료비가 접대비인가이다. 인정 문장은 '사회통념상 용인할 수 있는 통상의 비용'(s18)뿐이어서 받으면 결론을 되풀이한다.
-/

end I4

namespace I5

/-!
## 쟁점 2007두18000-5 — 보정용

법원의 결론: 처분이 그르다(쟁점 부분)
[s20] 원문: "그 선물비는 접대비가 아니라 광고선전비에 해당한다고 보아야 한다"

**미증명** (rule_gap): '원고를 홍보하여 이미지를 개선하기 위한 것'은 광고선전비 법리의 요건을 이 사건에 추론해 적용한 말이고, 그것이 접대비인가의 다툼 자체다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "그 내방객 등이 누구인지를 특정할 자료가 없어" -/
  f1 : w.toPublicAtLarge = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "대외적으로 원고를 홍보하여 원고의 이미지를 개선하기 위한 것" -/
  a1 : w.aimPromotion

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.toPublicAtLarge = true := by
  exact hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    toPublicAtLarge := true
    aimPromotion := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I5

namespace I6

/-!
## 쟁점 2007두18000-6 — 보정용

법원의 결론: 처분이 옳다(쟁점 부분)
[s20] 원문: "상패 제작비는 그 성질상 특정인을 위해 지출된 것으로서 접대비로 보아야 할 것이다"

**미증명** (no_facts): 상패를 받은 사람이 사업 관련자인지와 지출 목적(친목)을 말하는 인정 문장이 없다. s20은 '그 성질상 특정인을 위해 지출된 것'이라고만 한다(전문 확인).
-/

end I6

namespace I7

/-!
## 쟁점 2007두18000-7 — 보정용

법원의 결론: 처분이 옳다(쟁점 부분)
[s33] 원문: "원심의 위와 같은 판단은"

**미증명** (rule_gap): 접대비 여부를 가르는 '친목을 두텁게 하여 거래관계를 원활히 한다'는 목적 판단은 접대비 정의의 요건 그대로다. 이를 전제로 받으면 다툼이 된 성격 규정을 받는 것이고, 인정사실에서 그 목적을 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "원고의 거래처 임직원에게 지급한 부분" -/
  f1 : w.toBusinessContacts = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "그들과의 친목을 두텁게 하여 거래관계의 원활한 진행을 도모하기 위하여 무상으로 지출한 비용" -/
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

end I7

end VJK.CIT.Donation.Cases.C2007Du18000
