import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2013-03-28 선고 2010두24968 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-03-28_2010두24968.md` (sha256 `b1ca4b0b1932d93a…`).
문장 대장: `docs/gift45/ledger/2010두24968.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2010Du24968

namespace I1

/-!
## 쟁점 2010두24968-1 — 보정용

법원의 결론: 증여의제가 성립한다(과세 적법)
[s10] 원문: "원심이 이러한 판단은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: new_trust
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호 상속세 및 증여세법으로 전부 개정되기 전의 것, 이하 ‘구 상속세법’이라 한다) 제32조의2 제1항 또는 구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것, 이하 ‘구 상증세법’이라 한다) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 5193 ∨ w.lawBefore = some 6780
  /-- [s9] 원문: "소외 1 회사 발행주식 중 합계 27,480주를 원고들 명의로 보유하던 중 소외 1 회사의 이 사건 각 유상증자에 참여하여 원고들 명의로 그 신주인수대금을 납입한 사실" -/
  f2 : w.origin = .paidInIncrease
  /-- [s9] 원문: "이 사건 각 유상증자분 주식" -/
  f3 : w.asset = .share

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 각 유상증자분 주식은 소외 2가 원고들에게 그 명의를 신탁한 것으로서" -/
  a1 : w.ownerDiffers
  /-- [s13] 원문: "이 사건 명의신탁에 조세회피의 목적이 없다고 할 수 없다" -/
  a2 : w.avoidance

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NewTrust w ∧ ¬ NoAvoidance w := by
  refine ⟨?_, ?_⟩
  · have _ := hf.f1
    have _ := hf.f3
    have _ := ha.a1
    exact Or.inr (Or.inl hf.f2)
  · intro h; rcases h with h | h
    · exact h.2 ha.a2
    · rcases hf.f1 with e | e <;> simp [Lacks, e] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5193
    origin := .paidInIncrease
    asset := .share
    ownerDiffers := True
    avoidance := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010두24968-2 — 보정용

법원의 결론: 증여의제가 성립한다(과세 적법)
[s13] 원문: "이 사건 명의신탁에 조세회피의 목적이 없다고 할 수 없다고 판단한 것은 정당하고"

**미증명** (no_facts): 법원은 '다른 뚜렷한 목적에서 이루어졌다는 점에 대한 원고들의 입증이 없으므로 조세회피의 목적이 없다고 할 수 없다'고만 했다. 증명책임에 따른 판단이고 조세회피 목적이 있었다고 적극적으로 판단한 구절이 없어 w.avoidance를 전제로 받을 수 없다(추정·증명책임은 규칙으로 옮겨져 있지 않다). (2026-12-25: 증명 부족 판단을 추정·증명책임에 따라 w.avoidance로 받기로 규칙 설명을 바꿨다. 이 쟁점은 그 방식으로 다시 옮길 후보이며 아직 옮기지 않았다.)
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호 상속세 및 증여세법으로 전부 개정되기 전의 것, 이하 ‘구 상속세법’이라 한다) 제32조의2 제1항 또는 구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것, 이하 ‘구 상증세법’이라 한다) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 5193 ∨ w.lawBefore = some 6780
  /-- [s9] 원문: "이 사건 각 유상증자분 주식" -/
  f2 : w.asset = .share

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 각 유상증자분 주식은 소외 2가 원고들에게 그 명의를 신탁한 것으로서" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Has w 4283 19910101 ∧ Target w ∧ w.ownerDiffers := by
  refine ⟨?_, ?_, ha.a1⟩
  · rcases hf.f1 with h | h <;> simp [Has, h]
  · simp [Target, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5193
    asset := .share
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.NomineeTrust.Cases.C2010Du24968
