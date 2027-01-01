import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1987-07-21 선고 87누193 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-07-21_87누193.md` (sha256 `700bd37734889af1…`).
문장 대장: `docs/gift45/ledger/87누193.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C87Nu193

namespace I1

/-!
## 쟁점 87누193-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s18] 원문: "원심의 사실인정과 판단은 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: old_return_keeps, simple_trust_after_1982
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s8] 원문: "이 사건 건물을 신축한 후 위 건물에 관하여" -/
  f3 : w.asset = .building
  /-- [s8] 원문: "1984.10.29 위 김옥란 명의로 소유권보존등기를 하였다가" -/
  f4 : w.record = .landRegistry
  /-- [s8] 원문: "1984.10.29 위 김옥란 명의로 소유권보존등기를 하였다가" -/
  f5 : w.regDate = some 19841029
  /-- [s8] 원문: "같은 해 11.1 다시 원고명의로 소유권이전등기를 경료한 사실" -/
  f6 : w.returnKind = .assetToTrustor
  /-- [s8] 원문: "1984.10.29 위 김옥란 명의로 소유권보존등기를 하였다가 같은 해 11.1 다시 원고명의로 소유권이전등기를 경료한 사실" -/
  f7 : w.returnDate = some 19841101

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "이 사건 건물의 실질소유자인 원고가 이에 관하여 위 김옥란 명의로 소유권보존등기를 경료하므로써 그 실질소유자와 명의자가 달라지게 된" -/
  a1 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w ∧ OldReturnKeeps w := by
  refine ⟨Or.inl ⟨?_, ?_, ?_, ha.a1⟩, ?_, hf.f6, 19841029, 19841101, hf.f5, hf.f7, by decide, by decide⟩
  · simp [Has, hf.f1, hf.f2, hf.f5]
  · simp [Target, hf.f3, Lacks, hf.f1, hf.f5]
  · simp [Recorded, hf.f4]
  · simp [Lacks, hf.f1, hf.f5]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .building
    record := .landRegistry
    regDate := some 19841029
    returnKind := .assetToTrustor
    returnDate := some 19841101
    ownerOverall := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C87Nu193
