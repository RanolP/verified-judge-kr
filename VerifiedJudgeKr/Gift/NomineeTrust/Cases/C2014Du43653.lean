import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2017-01-12 선고 2014두43653 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-01-12_2014두43653.md` (sha256 `a966d18bfc49fe23…`).
문장 대장: `docs/gift45/ledger/2014두43653.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2014Du43653

namespace I1

/-!
## 쟁점 2014두43653-1 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s24] 원문: "이 사건에는 명의신탁 증여의제 규정을 적용할 수 없다고 한 원심판단의 결론은 정당하다"

이 판결이 스스로 세운 법리로 증명함: agreement_required
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2003. 12. 30. 법률 제7010호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 7010
  /-- [s17] 원문: "명의개서를 하지 아니한 채 기존 명의수탁자 명의로 유지하였다" -/
  f2 : w.record = .stale
  /-- [s16] 원문: "○○산업 주식회사의 주식 133,265주(이하 ‘이 사건 주식’이라고 한다)를 명의신탁하였다" -/
  f4 : w.asset = .share

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "원고와 기존의 명의수탁자 사이에 명의신탁 합의가 있었다고 인정할 증거가 없다고 하여" -/
  a1 : w.consent ≠ some true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ NameLent w := by
  intro h
  have hr := h.2.2.1
  simp [Recorded, hf.f2, ha.a1] at hr

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7010
    record := .stale
    consent := none
    asset := .share }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014두43653-2 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s35] 원문: "명의개서해태 증여의제 규정의 적용 대상에 해당한다고 볼 수는 없다"

이 판결이 스스로 세운 법리로 증명함: neglect_inheritance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2003. 12. 30. 법률 제7010호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 7010
  /-- [s17] 원문: "소외 1이 1996. 11. 2. 사망하였고, 이 사건 주식을 상속받은 원고는" -/
  f2 : w.acquiredHow = .inheritance
  /-- [s17] 원문: "명의개서를 하지 아니한 채 기존 명의수탁자 명의로 유지하였다" -/
  f3 : w.record = .stale
  /-- [s17] 원문: "명의개서기간인 2004. 12. 31.까지 명의개서를 하지 아니한 채" -/
  f4 : w.unregisteredUntil = some 20041231
  /-- [s16] 원문: "○○산업 주식회사의 주식 133,265주(이하 ‘이 사건 주식’이라고 한다)를 명의신탁하였다" -/
  f5 : w.asset = .share

theorem holding (w : World) (hf : Findings w) : ¬ Neglect w := by
  intro h
  have hc := h.2.2.2.2.1
  simp [NeglectCovers, hf.f1, hf.f2] at hc

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7010
    acquiredHow := .inheritance
    record := .stale
    unregisteredUntil := some 20041231
    asset := .share }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.NomineeTrust.Cases.C2014Du43653
