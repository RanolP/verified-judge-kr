import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 1997-04-08 선고 96누2200 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-04-08_96누2200.md` (sha256 `90737814eba7687f…`).
문장 대장: `docs/pit39/ledger/96누2200.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C96Nu2200

namespace I2

/-!
## 쟁점 96누2200-2 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (rule_conflict): 구 시행령 제57조④7호는 약정 지급일이, 없으면 용역 완료일(1990. 5. 31.)이 수입시기다. 약정 지급일은 판결문에 없다. 같은 사실에서 분쟁 확정일(1992)로 Struck, 완료일로 Upheld가 함께 나오고, 분쟁 법리가 조문상 날짜를 배제하는 우선순위가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "제57조 제4항 제7호" -/
  f1 : w.item = Item.personal
  /-- [s13] 원문: "원고가 위 분양대행사무를 종료한 1990. 5. 31." -/
  f2 : w.completed = some 19900531
  /-- [s15] 원문: "판결로써 1992년도에 그 채권의 범위가 확정" -/
  f3 : w.litigationFinal = some 19921009
  /-- [s8] 원문: "1990년 귀속 종합소득세" -/
  f4 : w.year = some 1990
  /-- [s8] 원문: "1990년 귀속 종합소득세" -/
  f5 : w.disp = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "명백히 부당한 분쟁이라고 보이지도 않으므로" -/
  a1 : w.disputeReasonable

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Ref w 19921009 := by
  exact Ref.disputed _ hf.f3 ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.personal
    completed := some 19900531
    litigationFinal := some 19921009
    year := some 1990
    disp := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.TimingTransfer.Cases.C96Nu2200
