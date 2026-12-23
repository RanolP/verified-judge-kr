import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1988-10-11 선고 88누27 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-10-11_88누27.md` (sha256 `6e90d196e04f6f52…`).
문장 대장: `docs/gift45/ledger/88누27.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C88Nu27

namespace I1

/-!
## 쟁점 88누27-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s12] 원문: "증여된 것으로 의제된다고 판단하고 있는바, 기록에 비추어볼 때 원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 판결문에 원고 명의 소유권이전등기를 한 날이 없고 상속세법 공포번호 표기도 없다. 그래서 1982. 1. 1. 시행법(제3474호)이 적용된다는 것(Has w 3474 19820101)과 토지가 대상 재산이라는 것(1997년 전 등기, Lacks w 5193 19970101)을 끌어낼 수 없다. 이 두 가지를 가정하면 본문 요건이 닫힌다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s11] 원문: "이 사건 토지들에 대하여 경료된 원고 명의의 소유권이전등기" -/
  f3 : w.asset = .land
  /-- [s11] 원문: "이 사건 토지들에 대하여 경료된 원고 명의의 소유권이전등기" -/
  f4 : w.record = .landRegistry
  /-- [s11] 원문: "원고의 의사와는 관계없이 실질소유자인 소외 조정환에 의하여 일방적으로 이루어진 것이라는 원고주장 사실을 인정하기에 족한 증거가 없다하여 이를 적법하게 배척" -/
  f5 : w.consent = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "그 실질소유자로부터 그 명의자인 원고에게" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Has w 3474 19820101 → Lacks w 5193 19970101 → Deemed w := by
  intro h1 h2
  have _ := hf.f5
  refine Or.inl ⟨h1, ?_, ?_, ha.a1⟩
  · simp only [Target, hf.f3]
    exact h2
  · simp [Recorded, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .land
    record := .landRegistry
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C88Nu27
