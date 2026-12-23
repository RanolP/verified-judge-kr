import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1990-07-13 선고 90누3461 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-07-13_90누3461.md` (sha256 `8d9a27211cf29f2c…`).
문장 대장: `docs/gift45/ledger/90누3461.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C90Nu3461

namespace I1

/-!
## 쟁점 90누3461-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s8] 원문: "그 사실인정과 법률적 판단을 수긍할 수 있고"

**미증명** (no_facts): 판결문에 원고 앞으로 소유권이전등기를 한 날을 말하는 구절이 없고 적용 법률의 공포번호 표기도 없다. 그래서 1982년 시행법(제3474호) 이후이고 1990. 12. 31. 개정(제4283호) 전이라는 버전 요건(Has·Lacks)을 끌어낼 수 없어 NoAvoidance w, Excepted w가 증명되지 않는다. 조세회피 목적이 없다는 판단(a2)은 있다. 선고일·원심 선고일로 등기 시기를 짐작하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s7] 원문: "농지인 이 사건 토지를 매수하여" -/
  f3 : w.asset = .land
  /-- [s7] 원문: "원고 명의의 소유권이전등기는" -/
  f4 : w.record = .landRegistry

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "부득이 위 소외 1의 6촌형인 원고에게 그 명의를 신탁해두었다가" -/
  a1 : w.ownerDiffers
  /-- [s7] 원문: "조세회피목적이 없이 이루어진 것이 명백하므로" -/
  a2 : ¬ w.avoidance

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ d, w.regDate = some d → 19820101 ≤ d → d < 19910101 → Excepted w := by
  intro d hd h1 h2
  refine Or.inl (Or.inr ⟨?_, ?_, Or.inr ha.a2⟩)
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

end VJK.Gift.NomineeTrust.Cases.C90Nu3461
