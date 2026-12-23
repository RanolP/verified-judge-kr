import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1989-09-12 선고 88누6559 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-09-12_88누6559.md` (sha256 `de152743d1c9e807…`).
문장 대장: `docs/pit96/ledger/88누6559.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C88Nu6559

namespace I1

/-!
## 쟁점 88누6559-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s9] 원문: "원고가 주장하는 이 사건 부동산의 매도가액은 이를 믿기가 어렵다 할 것인데도 원심이 위 매매계약서 내용에 의하여 그 매도한 실지매도가액이 확인된다 하여 원결정을 취소한 것은 경험칙에 어긋난 증거판단으로 판결결과에 영향을 미쳤다 하겠으므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "원고가 1985.3.1. 이 사건 부동산을 소외 이기석에게 매도하고 같은 해 7.13. 소유권이전등기를 경료하여 주고" -/
  f1 : ∃ d, w.transferDate = some d ∧ 19850301 ≤ d ∧ d ≤ 19850713
  /-- [s7] 원문: "이 사건 부동산" -/
  f2 : w.asset = .realty
  /-- [s7] 원문: "이 사건 부동산을 소외 이기석에게 매도하고" -/
  f3 : w.transferredTo = .individual
  /-- [s7] 원문: "양도소득에 관한 과세표준확정신고를 함에 있어 취득가액이 금 137,500,000원이고 양도가액이 금 130,000,000원이라는 증빙서류를 첨부하여 양도소득에 결손이 있었다고 신고한데 대하여" -/
  f4 : w.final = .actual
  /-- [s7] 원문: "피고가 원고의 신고를 믿지 아니하고 취득가액 및 양도가액을 모두 기준시가에 의한 가액으로 한 양도차익을 계산하여 이 사건 부과처분을 한" -/
  f5 : w.assessed = .standard

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고가 주장하는 이 사건 부동산의 매도가액은 이를 믿기가 어렵다 할 것인데도 원심이 위 매매계약서 내용에 의하여 그 매도한 실지매도가액이 확인된다 하여 원결정을 취소한 것은 경험칙에 어긋난 증거판단" -/
  a1 : ¬ w.filingConfirmed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ FilingGround w := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f1
  refine not_filing_of_not_confirmed w ?_ ha.a1
  intro ⟨_, h⟩
  simp only [LawHas, Has, hd] at h
  omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19850601
    final := .actual }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨⟨19850601, rfl, by decide, by decide⟩, rfl, rfl, rfl, rfl⟩, ⟨fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C88Nu6559
