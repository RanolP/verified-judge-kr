import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1994-12-09 선고 94누6840 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-12-09_94누6840.md` (sha256 `10834c6452c58961…`).
문장 대장: `docs/pit96/ledger/94누6840.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C94Nu6840

namespace I3

/-!
## 쟁점 94누6840-3 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s16] 원문: "양도차익의 범위에 관한 법리를 오해한 위법이 있다고 할 수 없으므로 논지도 역시 이유가 없다"

**미증명** (rule_gap): 법원은 이 사건 양도가 가치적 교환이 아닌 단순한 교환이어서 실지양도가액을 파악할 수 없고, 따라서 기준시가 양도차익이 실지양도가액을 넘는지(세액 한도)를 심리하지 않아도 위법이 없다고 했다. '단순한 교환이면 실지양도가액을 파악할 수 없다'는 법리(92누14472)는 규칙에 없고(rules_notes: 교환의 실지양도가액), 단순한 교환이라는 사실을 담을 어휘도 없다. 판결문에는 이 사건의 실지양도가액을 확인할 수 없다고 직접 인정한 사실 구절이 없어(일반 법리 문장 s15에만 있다) w.transferPrice = none을 전제로 두지 않았다. 그래서 ¬ CeilingExceeded w도 증명하지 못한다. Lawful w에 필요한 양도일·법률 개정 표기(StdEra w)와 신고에 관한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "피고가 이 사건 토지에 관하여 기준시가에 의하여 산출한 양도차익" -/
  f1 : w.assessed = .standard
  /-- [s16] 원문: "이 사건 토지" -/
  f2 : w.asset = .realty
  /-- [s9] 원문: "원고와 소외 주식회사 대구은행이 서로 그 경계를 침범하여 점거하고 있는 토지부분을 같은 면적만큼 분할하여 교환에 의하여 양도한 사실" -/
  f3 : w.transferredTo = .corporation
  /-- [m1] 원문: "구 소득세법시행령 (1991.12.31. 대통령령 제13540호로 개정되기 전의 것) 제115조 제1항 제1호 (가)목" -/
  f4 : w.decreeBefore = some 13540
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.assessDate = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Dec1996Off w := by
  simp [Dec1996Off, Lacks, hf.f6, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferredTo := .corporation
    decreeBefore := some 13540 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Basis.Cases.C94Nu6840
