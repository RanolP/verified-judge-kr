import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1990-03-27 선고 88누10619 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-03-27_88누10619.md` (sha256 `132e9cb6206d1726…`).
문장 대장: `docs/pit96/ledger/88누10619.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C88Nu10619

namespace I1

/-!
## 쟁점 88누10619-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s8] 원문: "위 증빙서류로서는 그 실지거래가액을 확인할 수 없다는 이유로 한 피고의 이 사건 부과처분을 취소하였는 바, 기록에 비추어 볼때 원심의 위 인정과 판단은 이를 수긍할 수 있고"

**미증명** (no_facts): Unlawful w는 과세관청이 쓴 기준(w.assessed)에 따라 갈리는데, 판결문에 피고가 기준시가로 과세했다는 구절이 없다('실지거래가액을 확인할 수 없다는 이유로 한 … 부과처분'에서 짐작될 뿐이다). 또 과세관청의 결정일과 시행령 개정 표기가 없어 구 시행령 제170조 제4항 적용 시기(Dec1996Off w)를 세울 수 없다. 그 시기임을 가정하면 기준시가 원칙 시기이고 제3호의 신고 사유를 갖췄다는 점을 부분 증명했다(증빙서류로 실지거래가액이 확인되지 않는다고 할 수 없다는 판단 1개를 전제로 받음. 이중부정을 푸는 데 고전논리를 썼다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 위 부동산을 매도한 것은 1983.5.24.인데" -/
  f1 : ∃ d, w.transferDate = some d ∧ 19830101 ≤ d ∧ d ≤ 19831231
  /-- [s8] 원문: "자산양도차익예정신고를 하면서 실지거래가액에 대한 증빙서류로서 그 매매계약서와 계약상대방의 거래확인서 및 인감증명서를 제출한 사실" -/
  f2 : w.prelim = .actual
  /-- [s8] 원문: "자산양도차익예정신고를 하면서 실지거래가액에 대한 증빙서류로서 그 매매계약서와 계약상대방의 거래확인서 및 인감증명서를 제출한 사실" -/
  f3 : w.docsByFinalDeadline = true
  /-- [s8] 원문: "이 사건 부동산의 양도차익" -/
  f4 : w.asset = .realty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고가 제출한 위 증빙서류에 의하여 취득 및 양도 당시의 실지거래가액을 확인할 수 있는 경우가 아니라고 인정할 수 없다고 보아" -/
  a1 : ¬ ¬ w.filingConfirmed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Unprovable w → Dec1996Off w → StdEra w ∧ FilingGround w := by
  intro hU hD
  obtain ⟨d, hd, h1, h2⟩ := hf.f1
  have hS : StdEra w := ⟨by simp only [LawHas, Has, hd]; omega, by simp only [LawLacks, Lacks, hd]; omega, Or.inl hf.f4⟩
  exact ⟨hS, .docs ⟨hS, hD⟩ (by simp only [DecLacks, Lacks, hd]; omega) hf.f3 ⟨Classical.not_not.mp ha.a1, hU⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19830524
    prelim := .actual
    docsByFinalDeadline := true
    filingConfirmed := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨⟨19830524, rfl, by decide, by decide⟩, rfl, rfl, rfl⟩, ⟨fun h => h trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C88Nu10619
