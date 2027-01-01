import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1987-02-24 선고 84누363 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-02-24_84누363.md` (sha256 `736e9f5cf24d28bb…`).
문장 대장: `docs/gift45/ledger/84누363.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C84Nu363

namespace I1

/-!
## 쟁점 84누363-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s11] 원문: "위 개정된 상속세법조항을 간과하였거나 그 해석을 그르쳐 판결결과에 영향을 미쳤다 할 것이다"

이 판결이 스스로 세운 법리로 증명함: simple_trust_after_1982
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "상속세법(1981.12.31 법률 제3474호로 개정된 것)" -/
  f2 : w.lawAs = some 3474
  /-- [s7] 원문: "원고명의로 1982.1.8경료된 소유권이전등기" -/
  f3 : w.regDate = some 19820108
  /-- [s7] 원문: "이 사건 부동산에 관하여 소외 강명심명의에서 원고명의로 1982.1.8경료된 소유권이전등기" -/
  f4 : w.asset = .land ∨ w.asset = .building
  /-- [s7] 원문: "원고명의로 1982.1.8경료된 소유권이전등기" -/
  f5 : w.record = .landRegistry
  /-- [s7] 원문: "위 강명심과 원고와의 합의에 의해" -/
  f6 : w.consent = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "위 부동산은 위 강 명심이가 원고에게 명의신탁한 것이라는 점을 인정하고도" -/
  a1 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w := by
  have _ := hf.f6
  refine Or.inl ⟨?_, ?_, ?_, ha.a1⟩
  · simp [Has, hf.f1, hf.f2]
  · rcases hf.f4 with h | h <;> simp [Target, h, Lacks, hf.f1, hf.f3]
  · simp [Recorded, hf.f5]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawAs := some 3474
    regDate := some 19820108
    asset := .land
    record := .landRegistry
    consent := some true
    ownerOverall := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C84Nu363
