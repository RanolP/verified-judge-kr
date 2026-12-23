import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1990-03-13 선고 90누424 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-03-13_90누424.md` (sha256 `72b078dfe6a435bf…`).
문장 대장: `docs/gift45/ledger/90누424.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C90Nu424

namespace I1

/-!
## 쟁점 90누424-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s9] 원문: "원심의 위 사실인정이나 판단은 옳고"

**미증명** (no_facts): 판결문에 원고 앞으로 명의개서를 한 날을 말하는 구절이 없고 적용 법률의 공포번호 표기도 없다. 그래서 제3474호 이후·제4283호 전이라는 버전 요건(Has·Lacks)을 끌어낼 수 없어 NoAvoidance w, Excepted w가 증명되지 않는다. 조세회피 목적이 없다는 판단(a2)은 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s8] 원문: "소외 한호항공주식회사의 이 사건 주식에 관하여" -/
  f3 : w.asset = .share
  /-- [s8] 원문: "원고 앞으로 양도를 원인으로 한 명의개서가 이루어진 것" -/
  f4 : w.record = .shareRegister

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "그 실질소유자인 소외 1 및 망 소외 2로부터 원고 앞으로 양도를 원인으로 한 명의개서가 이루어진 것" -/
  a1 : w.ownerDiffers
  /-- [s8] 원문: "위 명의개서는 조세회피의 목적없이 이루어진 진정한 의미의 명의신탁으로서" -/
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
    asset := .share
    record := .shareRegister
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C90Nu424
