import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1990-10-30 선고 90누6781 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-10-30_90누6781.md` (sha256 `69e2c8a30caa4cc8…`).
문장 대장: `docs/pit96/ledger/90누6781.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C90Nu6781

namespace I1

/-!
## 쟁점 90누6781-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s9] 원문: "여기에 더하여 다시 투기의 목적이 인정되어야 하는 것은 아니라는 원심의 판단은 정당하며"

**미증명** (no_facts): 거래 유형 해당(DealKind w)에는 기준시가 원칙 시기(StdEra w)가 필요한데, 판결문에 양도일이 없고 법률의 개정 번호 표기도 없다('소득세법 제23조, 제45조'라고만 적음). 시행령 표기(제12767호로 개정되기 전의 것)만으로는 법률 버전을 정할 수 없다. 과세관청이 실지거래가액으로 과세했다는 처분 내용 구절과 실지거래가액이 확인된다는 구절도 없어 Lawful w도 세울 수 없다. 시행령 버전 조건만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.transferDate = none
  /-- [s9] 원문: "이 사건토지의 양도당시 시행하던 소득세법시행령(1989.8.1. 대통령령 제12767호로 개정되기 전의 것) 제170조 제4항 제2호" -/
  f2 : w.decreeBefore = some 12767
  /-- [s9] 원문: "이 사건 토지는 면지역에 소재하는 것으로서" -/
  f3 : w.asset = .realty
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.assessDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.lawAsOf = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "국세청장이 지정한 재산제세조사사무처리규정(국세청훈령 제980호) 제72조 제3항 제6호 소정의 거래에 해당하고" -/
  a1 : w.directiveDeal

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Dec1996Off w ∧ DecLacks w 12767 19890801 := by
  exact ⟨by simp [Dec1996Off, Lacks, hf.f4, hf.f2], by simp [DecLacks, Lacks, hf.f1, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 12767
    directiveDeal := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C90Nu6781
