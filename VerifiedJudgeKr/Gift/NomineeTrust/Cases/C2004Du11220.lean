import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2006-09-22 선고 2004두11220 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-09-22_2004두11220.md` (sha256 `54088451d1e70e25…`).
문장 대장: `docs/gift45/ledger/2004두11220.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2004Du11220

namespace I1

/-!
## 쟁점 2004두11220-1 — 보정용

법원의 결론: 증여의제가 성립한다(과세 적법)
[s11] 원문: "위 명의신탁이 조세회피 목적이 아닌 다른 이유에 의하여 이루어졌음이 인정되지 않는 이 사건에 있어서 원심의 이러한 조치는 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 법원은 조세회피 목적이 아닌 다른 이유가 '인정되지 않는'다고만 했고(증명책임) 목적이 있었다고 적극적으로 판단하지 않았다. 규칙은 추정·증명책임을 명제로 옮기지 않아 ¬ NoAvoidance w를 끌어낼 수 없다. Deemed w도 안 된다: 주주명부 명의개서를 인정한 구절이 없다. (2026-12-25: 증명 부족 판단을 추정·증명책임에 따라 w.avoidance로 받기로 규칙 설명을 바꿨다. 이 쟁점은 그 방식으로 다시 옮길 후보이며 아직 옮기지 않았다.)
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(1998. 12. 28. 법률 제5582호로 개정되기 전의 것) 제43조 제1항" -/
  f1 : w.lawBefore = some 5582
  /-- [s15] 원문: "이 사건 최초 명의신탁 주식" -/
  f2 : w.asset = .share

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "위 명의신탁이 조세회피 목적이 아닌 다른 이유에 의하여 이루어졌음이 인정되지 않는 이 사건" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Has w 3474 19820101 ∧ Target w ∧ w.ownerDiffers := by
  refine ⟨?_, ?_, ha.a1⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5582
    asset := .share
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004두11220-2 — 보정용

법원의 결론: 증여의제가 성립한다(과세 적법)
[s12] 원문: "상고이유의 주장은 앞서 본 법 제43조 제1항의 명의신탁 증여추정규정의 입법 취지 등에 반하는 것으로서 받아들일 수 없다"

**미증명** (rule_gap): 쟁점은 '증여가 아닌 통상적인 명의신탁임이 입증되면 증여추정이 번복되는가'라는 법률 해석이고 법원은 이를 부정했다. 규칙은 제43조의 증여 '추정'과 그 번복을 명제로 옮기지 않았다(본문 요건 Deemed만 있다). 사실 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(1998. 12. 28. 법률 제5582호로 개정되기 전의 것) 제43조 제1항" -/
  f1 : w.lawBefore = some 5582

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5582 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2004두11220-3 — 보정용

법원의 결론: 증여의제가 성립한다(과세 적법)
[s15] 원문: "이 사건 유상증자분 주식을 원고들에게 명의신탁한 것이므로, 그 증여가액은 이 사건 유상증자분 주식가액으로 평가함이 상당한바"

이 판결이 스스로 세운 법리로 증명함: new_trust
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(1998. 12. 28. 법률 제5582호로 개정되기 전의 것) 제43조 제1항" -/
  f1 : w.lawBefore = some 5582
  /-- [s15] 원문: "소외인이 위 신주인수권을 행사하여 원고들 명의로 신주인수대금을 납입하여 이 사건 유상증자분 주식을" -/
  f2 : w.origin = .paidInIncrease
  /-- [s15] 원문: "이 사건 유상증자분 주식" -/
  f3 : w.asset = .share

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "위 명의신탁이 조세회피 목적이 아닌 다른 이유에 의하여 이루어졌음이 인정되지 않는" -/
  a1 : w.avoidance

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NewTrust w ∧ ¬ NoAvoidance w := by
  refine ⟨?_, ?_⟩
  · have _ := hf.f1
    have _ := hf.f3
    exact Or.inr (Or.inl hf.f2)
  · intro h; rcases h with h | h
    · exact h.2 ha.a1
    · simp [Lacks, hf.f1] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5582
    origin := .paidInIncrease
    asset := .share
    avoidance := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I5

/-!
## 쟁점 2004두11220-5 — 보정용

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s18] 원문: "이 사건 무상증자분 주식에 대하여 명의신탁을 이유로 증여세를 부과한 것은 위법하다고 판단하였는바"

이 판결이 스스로 세운 법리로 증명함: bonus_issue
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(1998. 12. 28. 법률 제5582호로 개정되기 전의 것) 제43조 제1항" -/
  f1 : w.lawBefore = some 5582
  /-- [s18] 원문: "이 사건 무상증자분 주식은 세진대리석이 자산재평가 적립금을 자본금으로 전입함에 따라 기존 주주들에게 지분비율대로 무상으로 배분한 것" -/
  f2 : w.origin = .bonusIssue
  /-- [s18] 원문: "원고들 명의의 이 사건 무상증자분 주식" -/
  f3 : w.asset = .share

theorem holding (w : World) (hf : Findings w) : Repeated w := by
  have _ := hf.f1
  have _ := hf.f3
  refine Or.inl ?_
  simp [hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5582
    origin := .bonusIssue
    asset := .share }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I5

end VJK.Gift.NomineeTrust.Cases.C2004Du11220
