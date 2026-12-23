import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1989-09-12 선고 88누11032 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-09-12_88누11032.md` (sha256 `b82c8e5d1127afc8…`).
문장 대장: `docs/pit96/ledger/88누11032.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C88Nu11032

namespace I1

/-!
## 쟁점 88누11032-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s16] 원문: "피고가 기준시가 (지방세법상의 과세시가표준)에 의하여 양도차익을 산정하여 양도소득세 및 방위세액을 산출하고 그 산출세액에 신고 및 납부불성실가산세를 부가하여 이 사건 과세처분을 하였음은 정당하다 할 것이다"

**미증명** (no_facts): 판결문은 취득·양도 시기를 '그 설시와 같이 각 취득, 양도'라고만 하고 양도일도 법령의 개정 표기도 적지 않아 기준시가 원칙 시기(StdEra w)인지 1982년까지의 실지거래가액 원칙 시기인지 정할 수 없다. 취득·양도 상대방(법인 등과의 거래 사유 배제), 실지거래가액이 확인되지 않는지, 확정신고기한까지 증빙서류를 내지 않았는지를 말하는 인정사실 구절도 없다(s12의 '증빙서류의 제출이 없을 때'는 일반 법리다). 신고가 없었으므로 기한 안의 증빙서류 제출이 없었다면 신고 사유가 없다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "자산양도차익예정신고나 과세표준확정신고를 하지 아니하였으므로" -/
  f1 : w.prelim = .none
  /-- [s16] 원문: "자산양도차익예정신고나 과세표준확정신고를 하지 아니하였으므로" -/
  f2 : w.final = .none
  /-- [s16] 원문: "피고가 기준시가 (지방세법상의 과세시가표준)에 의하여 양도차익을 산정하여" -/
  f3 : w.assessed = .standard
  /-- [s16] 원문: "원고는 이 사건 부동산들을 그 설시와 같이 각 취득, 양도하고서도" -/
  f4 : w.asset = .realty

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NoFiling w ∧ (w.docsByFinalDeadline = false → ¬ FilingGround w) := by
  exact ⟨⟨hf.f1, hf.f2⟩, fun h => not_filing_of_unfiled w (by simp [hf.f1]) (by simp [hf.f2]) h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C88Nu11032
