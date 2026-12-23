import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울고등법원 1990-11-23 선고 90구6905 (양도소득세등부과처분취소)

원문: precedent-kr `세무/하급심/서울고등법원_1990-11-23_90구6905.md` (sha256 `720b960bdd04e9a4…`).
문장 대장: `docs/pit_onehouse/ledger/90구6905.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C90Gu6905

namespace I1

/-!
## 쟁점 90구6905-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s10] 원문: "따라서 이의 양도로 인한 소득은 비과세소득이라고 할 것이므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1988.12.26.법률 제4019호로 개정되기 전의 것) 제5조" -/
  f1 : w.lawBefore = some 4019
  /-- [m1] 원문: "같은법시행령(1988.8.25. 대통령령 제12509호로 개정되기 전의 것) 제15조" -/
  f2 : w.decreeBefore = some 12509
  /-- [s7] 원문: "같은 해 9.13.자 분양처분고시 이전인 같은 해 5.2. 위 아파트 분양권을 소외인에게 돈 40,000,000원에 양도한 사실" -/
  f3 : w.transfer = some 19880502
  /-- [s7] 원문: "위 무허가건물과 함께 재개발조합에 출자한 다음, 그 대가로 관리처분계획에 따라 1988.2.22. 재개발조합으로부터 돈 27,238,000원 상당의 신구로아파트 (주소 2 생략) 23.69평을 분양받은 후, 같은 해 9.13.자 분양처분고시 이전인 같은 해 5.2. 위 아파트 분양권을 소외인에게 돈 40,000,000원에 양도한 사실" -/
  f4 : w.subject = .memberRight
  /-- [s7] 원문: "원고는 1983.3.29.부터 서울특별시 소유의 서울 구로구 (주소 1 생략)대 90.46평방미터 위에 무허가 건물 주택 1동(이하, 이 사건 무허가건물이라고 한다)을 소유하면서" -/
  f5 : w.acquired = some 19830329
  /-- [s7] 원문: "원고는 국내에 위 무허가 건물만을 소유하면서" -/
  f6 : w.others = []
  /-- [s7] 원문: "같은 날 그곳으로 주민등록을 옮겨 원고와 생계를 같이하는 가족과 함께 거주하여 오던 중, 1986.7.30. 위 무허가건물을 포함한 그 부근 일대에 관하여 도시재개발법에 의한 재개발사업 시행인가 고시가 되자, 같은 해 10.30. 그의 가족과 함께 같은 동 512의5로 이사한 후" -/
  f7 : w.resMonths = some 43

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "위 소득세법시행령 제15조 제1항 제3호에 규정된 부득이한 사유가 있어 거주하지 못한 경우에 해당하여" -/
  a1 : w.unavoidable

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OneHouse w := by
  refine ⟨by simp [SubjectOk, hf.f4], single_of_alone w (alone_of_nil w hf.f6), 19880502, ?_, ?_⟩
  · exact Or.inl ⟨hf.f3, Or.inr (by simp [Off, hf.f2, hf.f3])⟩
  · simp [PeriodBy, On, Off, HoldBy, plusYears, hf.f2, hf.f3, hf.f5]
    exact Or.inr ⟨19830329, Or.inl rfl, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4019
    decreeBefore := some 12509
    transfer := some 19880502
    subject := .memberRight
    acquired := some 19830329
    resMonths := some 43
    unavoidable := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C90Gu6905
