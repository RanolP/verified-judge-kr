import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1978-11-28 선고 78누107 (납세의무자지정고지처분취소)

원문: precedent-kr `세무/대법원/대법원_1978-11-28_78누107.md` (sha256 `e7399a8f25d45020…`).
문장 대장: `docs/nts39/ledger/78누107.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C78Nu107

namespace I1

/-!
## 쟁점 78누107-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s13] 원문: "다른 사정이 없는 한 위 동조에서 말하는 사업양수인으로 봄이 타당하다 할 것이니 원고를 위 최동섭의 제2차 납세의무자로 지정한 피고의 처분은 상당하다 할 것이다"

**미증명** (no_facts): 법원은 사업양수인(포괄적 승계) 해당 여부만 판단했다. Scope41의 나머지 요건을 채울 구절이 없다. (1) 조문 버전: '개정되기 전' 표기가 없고 원고에 대한 제2차 납세의무 납부고지일(noticeDate)을 적은 구절이 없어 Pre1993·Decree2019Off가 정해지지 않는다. (2) 시기: 양도인에 대한 부과일은 '1975.3.'으로 날짜(일)가 없고 사업 양도·양수일을 특정한 구절도 없다(계약일 1974.12.10., 1975.2.25.만 있고, 원심 인정으로는 부과가 계약보다 뒤로 읽힌다). 이 판결은 '양도 당시 이미 부과된 국세' 법리(80누150 이후)를 다루지 않았다. (3) 그 국세가 양도된 사업에 관한 것이라는 판단 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s7] 원문: "피고가 1975.3. 동인에게 부과처분한 1975년도 수시분 개인영업세 450,484원 및 사업소득세 1,435,067원" -/
  f3 : w.taxKind = .officialAssessed

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고가 소외 최동섭으로부터 그가 경영하던 서오슈퍼마켓의 시설물, 상품 및 비품일체를 매수하고 또 영업권을 인수하고 나아가 점포 건물을 일단 임차하였다가 후에 그 대지, 건물을 매수하여 같은 장소에서 동종의 영업을 하였다면 다른 사정이 없는 한 위 동조에서 말하는 사업양수인으로 봄이 타당하다" -/
  a1 : w.comprehensive

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    comprehensive := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C78Nu107
