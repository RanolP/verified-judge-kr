import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1990-10-10 선고 90누4143 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-10-10_90누4143.md` (sha256 `dd672bee2e2b4681…`).
문장 대장: `docs/gift45/ledger/90누4143.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C90Nu4143

namespace I1

/-!
## 쟁점 90누4143-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s9] 원문: "원심의 위와 같은 사실인정과 판단은 정당하고"

**미증명** (no_facts): 판결문에 원고 앞으로 소유권이전등기를 한 날을 말하는 구절이 없고 적용 법률의 공포번호 표기도 없다. '1982.8.13.부터 사업을 영위'는 충전소 영업 개시일이고 등기일과의 앞뒤가 적혀 있지 않다. 그래서 제3474호 이후·제4283호 전이라는 버전 요건(Has·Lacks)을 끌어낼 수 없어 NoAvoidance w, Excepted w가 증명되지 않는다. 증여세 회피 목적이 없다는 판단(a2)은 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s9] 원문: "이 사건 각 토지를 매수하고" -/
  f3 : w.asset = .land
  /-- [s9] 원문: "원고에게 명의신탁으로 소유권이전등기를 경료한 것" -/
  f4 : w.record = .landRegistry

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "소외회사가 이 사건 토지를 매수하여 원고에게 명의신탁으로 소유권이전등기를 경료한 것" -/
  a1 : w.ownerDiffers
  /-- [s9] 원문: "증여를 은폐하여 증여세를 회피할 목적으로 한 것이라고 할 수 없으므로" -/
  a2 : ¬ w.giftTaxAvoidance

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ d, w.regDate = some d → 19820101 ≤ d → d < 19910101 → Excepted w := by
  intro d hd h1 h2
  refine Or.inl (Or.inr ⟨?_, ?_, Or.inl ha.a2⟩)
  · simp only [Has, hf.f1, hf.f2, hd]
    exact Or.inr h1
  · simp only [Lacks, hf.f1, hd]
    exact h2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .land
    record := .landRegistry
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C90Nu4143
