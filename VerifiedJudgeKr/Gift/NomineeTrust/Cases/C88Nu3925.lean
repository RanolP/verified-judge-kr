import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1989-05-23 선고 88누3925 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-05-23_88누3925.md` (sha256 `a4fbfc17e1b54c51…`).
문장 대장: `docs/gift45/ledger/88누3925.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C88Nu3925

namespace I1

/-!
## 쟁점 88누3925-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s16] 원문: "증여의제규정은 적용되지 않는다고 보는 것이 타당하다"

**미증명** (rule_gap): 법원은 입법취지(가장행위에 의한 조세회피 방지, 명의자가 취득하는 법률상 지위에 대한 담세)에 비추어, 실제소유자의 소유명의 취득을 위해 부득이 명의자 앞으로 보존등기를 하고 잇대어 바로 실제소유자 앞으로 이전등기를 해 명의자에게 소유권을 행사할 기회가 전혀 없었던 경우에는 규정이 적용되지 않는다고 했다(s14~s16). 규칙에는 이 배제 사유가 없다. 법원은 '가장행위에 의한 증여회피의 가능성이 없다'고 했을 뿐 조세회피 목적이 없었다고 판단한 구절은 없어서 ¬ w.giftTaxAvoidance·¬ w.avoidance를 판단 전제로 받지 않았고, 따라서 Excepted w(NoAvoidance)도 끌어낼 수 없다. 합의가 있었으므로 Unilateral도 아니고, Returned는 제5193호 이후에만 적용된다. 인정사실에 규칙을 적용하면 본문 요건(NameLent w)은 갖춰진다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s13] 원문: "이 사건 공장건물을 1985.12.18.경 신축하였는데" -/
  f3 : w.asset = .building
  /-- [s13] 원문: "건축허가명의자인 원고명의로 일단 소유권보존등기를 한 후" -/
  f4 : w.record = .landRegistry
  /-- [s13] 원문: "1985.12.21. 건축허가명의자인 원고명의로 일단 소유권보존등기를 한 후" -/
  f5 : w.regDate = some 19851221
  /-- [s13] 원문: "원고와의 합의하에" -/
  f6 : w.consent = some true
  /-- [s13] 원문: "1985.12.21. 건축허가명의자인 원고명의로 일단 소유권보존등기를 한 후 즉일로 위 조합명의로 소유권이전등기를 마쳤다는 것이고" -/
  f7 : w.returnDate = some 19851221

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "등기상 위와 같은 명의신탁의 경위가 분명하게 드러나 있어" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : NameLent w := by
  have _ := hf.f6
  have _ := hf.f7
  refine ⟨?_, ?_, ?_, ha.a1⟩
  · simp [Has, hf.f1, hf.f2, hf.f5]
  · simp [Target, hf.f3, Lacks, hf.f1, hf.f5]
  · simp [Recorded, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .building
    record := .landRegistry
    regDate := some 19851221
    consent := some true
    returnDate := some 19851221
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C88Nu3925
