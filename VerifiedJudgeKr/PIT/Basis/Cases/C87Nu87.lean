import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1987-05-12 선고 87누87 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-05-12_87누87.md` (sha256 `63bb87968ce07bec…`).
문장 대장: `docs/pit96/ledger/87누87.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C87Nu87

namespace I1

/-!
## 쟁점 87누87-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s17] 원문: "같은 취지에서 한 원심의 판단은 정당하고"

**미증명** (no_facts): 혼합 과세의 Unlawful w는 EraB w(구 시행령 제170조 제4항 적용 시기)가 필요한데, 판결문에 과세관청의 결정일도 시행령의 개정 표기도 없어 Dec1996Off w를 세울 수 없다(선고일은 쓰지 않는다). 그 시기임을 가정하면 지방자치단체로부터의 취득이고 양쪽 실지거래가액이 모두 확인되어 혼합 과세가 위법하다는 점을 부분 증명했다(양쪽 가액이 확인된다는 판단 2개를 전제로 받음).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 1982.12.27 부천시로부터 이 사건 토지를 매입한 후" -/
  f1 : w.acqDate = some 19821227
  /-- [s9] 원문: "1983.4.14 이를 소외 송상훈에게 매도하고도" -/
  f2 : w.transferDate = some 19830414
  /-- [s9] 원문: "이 사건 토지를 매입한 후" -/
  f3 : w.asset = .realty
  /-- [s10] 원문: "이 사건 토지의 취득은 지방자치단체와의 거래이어서" -/
  f4 : w.acquiredFrom = .localGov
  /-- [s9] 원문: "그 자산양도차익의 예정신고나 과세표준확정신고를 아니하자" -/
  f5 : w.prelim = .none
  /-- [s9] 원문: "그 자산양도차익의 예정신고나 과세표준확정신고를 아니하자" -/
  f6 : w.final = .none
  /-- [s10] 원문: "소득세법시행령 제170조 제1항 단서에 의하여 결정한 기준시가를 양도가액으로 하여 이 사건 부과처분을 하였다는 것이고" -/
  f7 : w.assessed = .mixed
  /-- [s9] 원문: "1983.4.14 이를 소외 송상훈에게 매도하고도" -/
  f8 : w.transferredTo = .individual

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "취득당시의 실지거래가액이 확인된 경우로서" -/
  a1 : ∃ a, w.acqPrice = some a
  /-- [s11] 원문: "양도당시의 실지거래가액도 확인되는 경우이므로" -/
  a2 : ∃ p, w.transferPrice = some p

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Dec1996Off w → Unlawful w := by
  intro hD
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f2], by simp [LawLacks, Lacks, hf.f2], Or.inl hf.f3⟩
  have hB : EraB w := ⟨hS, hD⟩
  simp only [Unlawful, hf.f7]
  exact Or.inr ⟨hB, .public hB (by simp [DecLacks, Lacks, hf.f2]) (Or.inl ⟨by simp [hf.f4], ha.a1⟩), ha.a2, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqDate := some 19821227
    transferDate := some 19830414
    acquiredFrom := .localGov
    assessed := .mixed
    acqPrice := some 1
    transferPrice := some 1 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨⟨1, rfl⟩, ⟨1, rfl⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C87Nu87
