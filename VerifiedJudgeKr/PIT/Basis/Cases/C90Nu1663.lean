import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1990-10-12 선고 90누1663 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-10-12_90누1663.md` (sha256 `9e18c7bbc4bb4ee6…`).
문장 대장: `docs/pit96/ledger/90누1663.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C90Nu1663

namespace I1

/-!
## 쟁점 90누1663-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s9] 원문: "원심이 같은 취지에서 원고가 법인에게 이 사건 토지를 양도한 것으로 판단한 조치에 소론과 같은 법리오해의 위법이 있다 할 수 없다"

**미증명** (no_facts): 제1호 사유(DealKind.public)는 법인과 한 거래의 실지거래가액이 확인되어야 하는데(PublicConfirmed w), 판결문에 실지양도가액의 금액이나 그것이 확인된다는 구절이 없다('매매대금 전액이 지급되었다'고만 한다). '원고는 이 사건 토지를 평당 금 400,000원씩 대금 80,800,000원에 매수한 사실'이라는 구절은 글자대로는 원고의 취득가액인데, 문맥상 이 사건 매매대금을 가리키는 것일 수도 있어 어느 쪽으로도 옮기지 않았다. 피고가 실지거래가액으로 과세했다는 구절도 없어 Lawful w는 더욱 세울 수 없다. 결정일과 시행령 개정 표기(제12767호는 법령·법리 문장 s8에만 있다)가 인정사실 출처에 없어 EraB w도 세우지 못했다. 기준시가 원칙 시기, 제12767호 전의 시행령, 양도 상대방이 개인이 아니라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1987.7.22. 원고를 매도인, 소외인을 매수인으로 하는 매매계약이 이루어지고 당일 매매대금 전액이 위 회사로부터 원고에게 지급되었으며" -/
  f1 : w.transferDate = some 19870722
  /-- [s9] 원문: "이 사건 토지" -/
  f2 : w.asset = .realty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원심이 같은 취지에서 원고가 법인에게 이 사건 토지를 양도한 것으로 판단한 조치에 소론과 같은 법리오해의 위법이 있다 할 수 없다" -/
  a1 : w.transferredTo = .corporation

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : StdEra w ∧ DecLacks w 12767 19890801 ∧ w.transferredTo ≠ .individual := by
  refine ⟨⟨by simp [LawHas, Has, hf.f1], by simp [LawLacks, Lacks, hf.f1], Or.inl hf.f2⟩, by simp [DecLacks, Lacks, hf.f1], by simp [ha.a1]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19870722
    transferredTo := .corporation }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C90Nu1663
