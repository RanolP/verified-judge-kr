import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2020-04-29 선고 2014두2331 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-04-29_2014두2331.md` (sha256 `fc98fd016f5236dc…`).
문장 대장: `docs/gift45/ledger/2014두2331.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2014Du2331

namespace I1

/-!
## 쟁점 2014두2331-1 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s18] 원문: "원심의 판단을 기록에 비추어 살펴보더라도 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나는 등의 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 6780
  /-- [s34] 원문: "영남제분의 유상증자 과정에서 합계 25,000주(이하 ‘원고 1 명의의 1차 주식’이라고 한다)를 인수하여" -/
  f2 : w.asset = .share
  /-- [s34] 원문: "2000. 12. 31. 원고 1 명의로 명의개서를 마쳤다" -/
  f3 : w.record = .shareRegister
  /-- [s34] 원문: "2000. 12. 31. 원고 1 명의로 명의개서를 마쳤다" -/
  f4 : w.regDate = some 20001231

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s45] 원문: "원고 1 명의의 1차 주식은 소외인이 한국투자증권 계좌를 통해 원고 1 앞으로 명의개서한 최초의 명의신탁 주식이고" -/
  a1 : w.ownerDiffers
  /-- [s21] 원문: "이 사건 각 명의신탁에 조세회피의 목적이 없었다는 점에 관하여 원고들의 증명이 부족하다" -/
  a2 : w.reason = .notShown
  /-- [s45] 원문: "원고 1 앞으로 명의개서한 최초의 명의신탁 주식" -/
  a3 : w.consent ≠ some false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w ∧ ¬ Unilateral w ∧ ¬ NoAvoidance w := by
  refine ⟨?_, ?_, ?_⟩
  · refine Or.inl ⟨?_, ?_, ?_, ha.a1⟩
    · simp [Has, hf.f1]
    · simp [Target, hf.f2]
    · simp [Recorded, hf.f3]
  · exact ha.a3
  · intro h; rcases h with h | h
    · exact h.2 (by simp [ha.a2])
    · simp [Lacks, hf.f1] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6780
    asset := .share
    record := .shareRegister
    regDate := some 20001231
    ownerDiffers := True
    reason := .notShown }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014두2331-2 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s22] 원문: "원심의 이러한 판단에 상고이유 주장과 같이 명의신탁 증여의제의 조세회피목적에 관한 법리를 오해하거나 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어난 잘못이 없다"

**미증명** (rule_gap): 법원은 조세회피 목적이 없었다는 점에 관한 원고들의 증명이 부족하다는 원심 판단을 수긍했다(s21, s22). 지금 규칙(NoAvoidance)은 증명 부족 판단을 w.avoidance로 받는다. 이 쟁점에는 아직 그 전제를 옮기지 않았다. 옮기면 ¬ NoAvoidance w는 규칙에서 나온다. 지금은 w.avoidance를 가정한 부분 증명만 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 6780

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.avoidance → ¬ NoAvoidance w := by
  intro h
  exact not_noAvoidance_of_avoidance w (by simp [Lacks, hf.f1]) h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6780 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I4

/-!
## 쟁점 2014두2331-4 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s45] 원문: "별개의 새로운 명의신탁 주식이므로, 이 사건 법률조항에 따른 과세대상이 될 수 있다"

이 판결이 스스로 세운 법리로 증명함: separate_purchase
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 6780
  /-- [s40] 원문: "우리투자증권 계좌’라고 한다)를 개설하고 투자금을 입금한 다음, 그 증권계좌를 이용하여 2001. 1. 8. 영남제분 주식 35,000주를 매수하였다가" -/
  f2 : w.origin = .boughtBeforeSale
  /-- [s41] 원문: "남은 영남제분 주식 30,800주(이하 ‘원고 1 명의의 3차 주식’이라고 한다)에 관하여 2001. 12. 31.에 명의개서를 마쳤다" -/
  f4 : w.record = .shareRegister
  /-- [s41] 원문: "2001. 12. 31.에 명의개서를 마쳤다" -/
  f5 : w.regDate = some 20011231
  /-- [s41] 원문: "영남제분 주식 30,800주" -/
  f6 : w.asset = .share

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s45] 원문: "원고 1 명의의 3, 4차 주식은 1차 주식을 매도하기 전에 다른 증권계좌를 통해 매수한 별개의 새로운 명의신탁 주식이므로" -/
  a1 : w.ownerDiffers
  /-- [s21] 원문: "이 사건 각 명의신탁에 조세회피의 목적이 없었다는 점에 관하여 원고들의 증명이 부족하다" -/
  a2 : w.reason = .notShown

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w ∧ NewTrust w ∧ ¬ NoAvoidance w := by
  refine ⟨Or.inl ⟨?_, ?_, ?_, ha.a1⟩, ?_, ?_⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f6]
  · simp [Recorded, hf.f4]
  · simp [NewTrust, hf.f2]
  · intro h; rcases h with h | h
    · exact h.2 (by simp [ha.a2])
    · simp [Lacks, hf.f1] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6780
    record := .shareRegister
    regDate := some 20011231
    asset := .share
    origin := .boughtBeforeSale
    ownerDiffers := True
    reason := .notShown }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

namespace I5

/-!
## 쟁점 2014두2331-5 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s49] 원문: "심리한 후 그 결과에 따라 2차 주식이 이 사건 법률조항에 따른 과세대상인지 여부를 판단하여야 한다"

**미증명** (court_undetermined): 대법원은 원고 1 명의의 2차 주식이 1차 주식의 매도대금으로 취득된 것인지(매도대금을 보관하다가 다시 입금해 매수대금으로 썼는지)를 심리하지 않았다는 이유로 파기환송했고, 과세대상인지는 결론을 내지 않았다(s49~s52).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s36] 원문: "남은 영남제분 주식 30,648주(이하 ‘원고 1 명의의 2차 주식’이라고 한다)에 관하여 2005. 12. 31.에 명의개서를 마쳤다" -/
  f1 : w.record = .shareRegister
  /-- [s36] 원문: "2005. 12. 31.에 명의개서를 마쳤다" -/
  f2 : w.regDate = some 20051231
  /-- [s36] 원문: "영남제분 주식 30,648주" -/
  f3 : w.asset = .share

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    record := .shareRegister
    regDate := some 20051231
    asset := .share }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I5

namespace I7

/-!
## 쟁점 2014두2331-7 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s76] 원문: "2000. 12. 31. 원고 2 명의로 명의개서되었음을 알 수 있다"

**미증명** (circular): 다툰 점은 원고 2 명의의 2차 주식이 명의개서되었는지다(s71~s77). 대법원이 증권계좌 거래내역과 주주일람부로 명의개서되었다고 인정한 것(s65, s76)을 전제로 받으면 목표(Recorded w)가 바로 나오고 규칙이 하는 일이 없다. 과세대상인지는 환송 뒤 심리하라고 했다(s78).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 6780
  /-- [s65] 원문: "2000. 12. 31.에 원고 2 명의로 명의개서를 마쳤다" -/
  f2 : w.record = .shareRegister
  /-- [s65] 원문: "2000. 12. 31.에 원고 2 명의로 명의개서를 마쳤다" -/
  f3 : w.regDate = some 20001231
  /-- [s65] 원문: "85,094주(이하 ‘원고 2 명의의 2차 주식’이라고 한다)를 인수하여" -/
  f4 : w.asset = .share

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6780
    record := .shareRegister
    regDate := some 20001231
    asset := .share }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I7

end VJK.Gift.NomineeTrust.Cases.C2014Du2331
