import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1996-07-26 선고 95누14855 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-07-26_95누14855.md` (sha256 `b25da1116b02dd41…`).
문장 대장: `docs/metro13/ledger/95누14855.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C95Nu14855

namespace I1

/-!
## 쟁점 95누14855-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s23] 원문: "이 사건 부동산등기가 등록세 중과대상이 된다고 본 원심의 판단은 정당하고"

**미증명** (no_facts): `Heavy w`에는 (1) 부동산 소재지(`PropOk`)와 (2) 1985. 8. 26. 이후 범위 요건인 `related`(당해 법인과 관계되어 취득)가 필요한데, 부동산이 어디에 있는지 적은 인정사실 문장이 없고, 법원은 '일체의 부동산등기'라는 이유로 관계 여부를 따지지 않았다('업무와 관련하여 일시 행하여진 것이었다 하더라도'는 가정적 표현이다). 설립 요건과 버전, 5년 이내만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s23] 원문: "이 사건 부동산등기가 등록세 중과대상이 된다고 본 원심의 판단" -/
  f4 : w.tax = .registration
  /-- [s17] 원문: "원고 법인이 설립된 후 5년 이내에 그 앞으로 부동산에 관한 소유권이전등기를 경료한 이상" -/
  f5 : w.basis = .metroCorp
  /-- [s17] 원문: "원고 법인은 1992. 11. 3. 본점 소재지를 서울특별시로 하여 설립된 후" -/
  f6 : w.eventKind = .establishment
  /-- [s17] 원문: "원고 법인은 1992. 11. 3. 본점 소재지를 서울특별시로 하여 설립된 후" -/
  f7 : w.eventDate = some 19921103
  /-- [s17] 원문: "원고 법인은 1992. 11. 3. 본점 소재지를 서울특별시로 하여 설립된 후" -/
  f8 : w.eventPlace = some .seoul
  /-- [s17] 원문: "1994. 4. 15. 이 사건 부동산에 대하여 경락을 원인으로 소유권이전등기를 경료하였다는 것인바" -/
  f9 : w.regDate = some 19940415

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "원고 법인이 설립된 후 5년 이내에 그 앞으로 부동산에 관한 소유권이전등기를 경료한 이상" -/
  a1 : Within5y w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : TriggerMet w ∧ OldRegime w ∧ On w 11751 19850826 ∧ Within5y w := by
  refine ⟨?_, ⟨hf.f5, hf.f4⟩, ⟨?_, Or.inl ⟨19940415, ?_, by decide⟩⟩, ha.a1⟩
  · simp only [TriggerMet, hf.f6]
    exact ⟨.seoul, hf.f8, trivial⟩
  · simp [decreeHas, hf.f2]
  · simp [taxDate, hf.f4, hf.f9]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventDate := some 19921103
    eventPlace := some .seoul
    regDate := some 19940415
    acqDate := some 19940415 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨⟨19921103, 19940415, rfl, rfl, by decide, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C95Nu14855
