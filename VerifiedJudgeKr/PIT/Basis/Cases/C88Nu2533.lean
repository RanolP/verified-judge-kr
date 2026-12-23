import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1988-12-20 선고 88누2533 (방위세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-12-20_88누2533.md` (sha256 `f615005a968c385a…`).
문장 대장: `docs/pit96/ledger/88누2533.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C88Nu2533

namespace I1

/-!
## 쟁점 88누2533-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s11] 원문: "위 시행규칙 제56조의5 제5항에 규정하는 산식에 의하여 산출한 기준시가에 의하여야 할 것이다"

**미증명** (no_facts): 판결문에 과세관청이 양도차익을 어떤 기준으로 산정했는지(w.assessed) 말하는 구절이 없고, 양도일도 법령 공포번호 표기도 없어 EraB(구 시행령 제170조 적용 시기)를 세울 수 없다. 그래서 MixedOk w(혼합 과세의 Lawful)도 DealKind w도 증명되지 않는다. 한쪽 실지거래가액만 확인되고 국가와의 거래로 그 양도가액이 확인된다는 점만 부분 증명했다. 또 이 판결의 실제 다툼은 취득가액 환산 방법(시행규칙 제56조의5 제5항 산식인지, 제6항의 국세청장이 정하는 방법·배율방법인지)인데 환산가액 계산은 규칙에 없다(rule_gap).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 토지" -/
  f1 : w.asset = .realty
  /-- [s10] 원문: "이 사건 토지와 같이 국가에게 양도되어" -/
  f2 : w.transferredTo = .state
  /-- [s10] 원문: "양도당시의 실지거래가액은 확인되나" -/
  f3 : ∃ p, w.transferPrice = some p
  /-- [s10] 원문: "취득당시의 실지거래가액은 확인할 수 없는 경우" -/
  f4 : w.acqPrice = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OneSideFound w ∧ PublicConfirmed w := by
  exact ⟨Or.inl ⟨hf.f3, hf.f4⟩, Or.inr ⟨by simp [hf.f2], hf.f3⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferredTo := .state
    transferPrice := some 1 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨1, rfl⟩, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C88Nu2533
