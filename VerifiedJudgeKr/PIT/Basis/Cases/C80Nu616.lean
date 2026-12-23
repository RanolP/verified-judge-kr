import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1981-03-10 선고 80누616 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1981-03-10_80누616.md` (sha256 `4559c245c5a724f9…`).
문장 대장: `docs/pit96/ledger/80누616.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C80Nu616

namespace I2

/-!
## 쟁점 80누616-2 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s25] 원문: "원심의 위 사실인정을 수긍할 수 있고, 그 사실인정 과정에 채증법칙 위배의 위법이나 소론 심리미진의 위법 있음을 단정할 수 없으며, 원심의 판단 또한 정당하고"

**미증명** (no_facts): Lawful w는 과세관청이 쓴 기준(w.assessed)에 따라 갈리는데, 판결문에는 원심이 양도가액과 취득가액을 다같이 시가표준액에 따라 산정하고 원고 청구의 일부를 배척했다는 구절만 있고 피고가 어떤 기준으로 과세했는지를 말하는 구절이 없다. 1975년 양도분으로서 실지거래가액이 불분명해 시가표준액에 의할 사유(OldStandardGround)가 있다는 점은 부분 증명했다(불분명하다는 점은 판단 전제).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "1975.5.23에 위 제소전 화해에 의하여 위 가등기에 기한 본등기를 동 소외인 명의로 경료하고" -/
  f1 : w.transferDate = some 19750523
  /-- [s21] 원문: "소득세법 제95조 소정의 자산양도차익 예정신고나" -/
  f2 : w.prelim = .none
  /-- [s22] 원문: "동법 제100조 소정의 과세표준 확정신고를 한 바도 없고" -/
  f3 : w.final = .none
  /-- [s20] 원문: "원고 소유인 원심설시의 본건 임야를 제공하여" -/
  f4 : w.asset = .realty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "그 양도소득 금액을 계산함에 있어서는 실지 거래가액이 불분명한 경우로 보아" -/
  a1 : Unclear w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : OldStandardGround w := by
  exact ⟨by simp [OldActualEra, LawLacks, Lacks, hf.f1], ha.a1, Or.inl (by simp [Law1975, LawLacks, Lacks, hf.f1])⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19750523 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨Or.inl rfl⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C80Nu616
