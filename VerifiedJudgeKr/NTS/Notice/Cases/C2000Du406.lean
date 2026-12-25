import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2001-09-14 선고 2000두406 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-09-14_2000두406.md` (sha256 `9a60fade5adea2ae…`).
문장 대장: `docs/ntc9/ledger/2000두406.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C2000Du406

namespace I3

/-!
## 쟁점 2000두406-3 — 보정용

법원의 결론: 그 고지 하자를 이유로는 처분이 취소·무효가 되지 않는다
[s17] 원문: "이 사건 처분에 원고 주장과 같은 절차상의 하자가 있다고는 할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "증여세 과세표준과 세액의 계산명세서" -/
  f1 : w.tax = some .gift
  /-- [s17] 원문: "납세고지서에는 과세연도·세목·세액 및 그 산출근거·납부기한과 납부장소를 명시하였고" -/
  f2 : .year ∈ w.written
  /-- [s17] 원문: "납세고지서에는 과세연도·세목·세액 및 그 산출근거·납부기한과 납부장소를 명시하였고" -/
  f3 : .taxKind ∈ w.written
  /-- [s17] 원문: "납세고지서에는 과세연도·세목·세액 및 그 산출근거·납부기한과 납부장소를 명시하였고" -/
  f4 : .amount ∈ w.written
  /-- [s17] 원문: "납세고지서에는 과세연도·세목·세액 및 그 산출근거·납부기한과 납부장소를 명시하였고" -/
  f5 : .basis ∈ w.written
  /-- [s17] 원문: "납세고지서에는 과세연도·세목·세액 및 그 산출근거·납부기한과 납부장소를 명시하였고" -/
  f6 : .dueDate ∈ w.written
  /-- [s17] 원문: "납세고지서에는 과세연도·세목·세액 및 그 산출근거·납부기한과 납부장소를 명시하였고" -/
  f7 : .place ∈ w.written
  /-- [s17] 원문: "증여세 과세표준과 세액의 계산명세서도 첨부한 사실" -/
  f8 : .statement ∈ w.written

theorem holding (w : World) (hf : Findings w) : Stated w := by
  refine ⟨?_, fun _ => hf.f8⟩
  intro i hi
  simp [coreItems] at hi
  rcases hi with rfl | rfl | rfl | rfl | rfl | rfl
  · exact hf.f2
  · exact hf.f3
  · exact hf.f4
  · exact hf.f5
  · exact hf.f6
  · exact hf.f7

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .gift
    written := [.year, .taxKind, .amount, .basis, .dueDate, .place, .statement] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Notice.Cases.C2000Du406
