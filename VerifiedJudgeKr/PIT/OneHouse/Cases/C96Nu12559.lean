import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1997-06-13 선고 96누12559 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-06-13_96누12559.md` (sha256 `2a7b638081b13bab…`).
문장 대장: `docs/pit_onehouse/ledger/96누12559.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C96Nu12559

namespace I1

/-!
## 쟁점 96누12559-1 — 옛 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s8] 원문: "이러한 사유는 위에서 본 법리에 비추어 볼 때 시행규칙 제6조 제4항 제1호 소정의 부득이한 사유에 해당한다고 봄이 상당하다"

**미증명** (no_facts): OneHouseExcused w에는 양도일 현재 1주택(Single w)이 필요한데, 판결문에 원고 세대가 양도 당시 다른 주택을 소유하지 않았다는 인정사실 구절이 없다(s7의 '1세대 1주택의 소유자'는 법리 설시다). 대법원은 부득이한 사유 해당 여부만 판단하고 파기환송했다. 본문 기간 요건도 3년 거주·5년 보유(1988. 9. 29.~1992. 12. 29.) 어느 것도 채우지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1993. 12. 31. 법률 제4661호로 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4661
  /-- [m1] 원문: "구 소득세법시행령(1992. 12. 31. 대통령령 제13802호로 개정되기 전의 것) 제15조 제1항 제3호" -/
  f2 : w.decreeBefore = some 13802
  /-- [s7] 원문: "원고가 1988. 9. 29. 이 사건 아파트의 소재지(서울)가 아닌 부산지방검찰청 검사로 근무하면서 이를 취득하였고" -/
  f3 : w.acquired = some 19880929
  /-- [s7] 원문: "1992. 9. 21. 장기해외연수파견대상자 확정통보를 받고, 그 해 12. 29. 이 사건 아파트를 양도하였으며" -/
  f4 : w.transfer = some 19921229
  /-- [s7] 원문: "그 해 12. 29. 이 사건 아파트를 양도하였으며" -/
  f5 : w.subject = .house
  /-- [s7] 원문: "이 사건 아파트를 양도하였으며" -/
  f6 : w.apartment = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "시행규칙 제6조 제4항 제1호 소정의 부득이한 사유에 해당한다고 봄이 상당하다" -/
  a1 : w.unavoidable

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Excused w := by
  exact Or.inl ⟨by simp [Off, hf.f2, hf.f4], Or.inl ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4661
    decreeBefore := some 13802
    acquired := some 19880929
    transfer := some 19921229
    apartment := true
    unavoidable := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C96Nu12559
