import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1985-09-10 선고 85누438 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-09-10_85누438.md` (sha256 `04f0a4a3bc993b27…`).
문장 대장: `docs/pit96/ledger/85누438.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C85Nu438

namespace I1

/-!
## 쟁점 85누438-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s9] 원문: "기준시가에 의하지 아니하고 실지거래가액에 의하여 그것을 산정한 조치는 정당하다고 판단하였는바, 원심이 확정한 사실관계를 위 관계법령에 비추어 살펴보면 원심의 위 판단은 정당한 것으로 수긍이 가고"

**미증명** (vocab_gap): Lawful w(실지거래가액 과세)는 DealKind.directive를 거쳐야 하고 그 전제인 EraB w는 Dec1996Off w(대통령령 제14860호 적용 전)를 요구한다. 판결문에는 처분일도 시행령의 개정 표기(대통령령 번호)도 없어 Dec1996Off w를 세울 수 없다. 1985년 선고라는 사실로는 분명하지만 선고일을 담는 어휘가 없다(rules_notes: 결정일도 시행령 표기도 없는 1995년 이전 판결은 EraB를 세울 수 없다). 기준시가 원칙 시기이고, 양쪽 실지거래가액이 확인되며, 대통령령 제12767호 개정 전이라는 점은 부분 증명했다. 여기에 판단 전제 w.directiveDeal과 EraB w만 더해지면 Lawful w가 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1983.9.13. 소외 1로부터 서울 성동구 (주소 생략). 대 78평을 매매대금 56,500,000원, 잔금지급기일 같은 해 10.22.로 정하여 매수하였다가 같은 해 10.1. 이 토지를 다시 소외 2에게 대금 71,000000원, 잔금수령일 같은 해 11.10.로 정하여 매도한 사실" -/
  f1 : ∃ d, w.transferDate = some d ∧ 19831001 ≤ d ∧ d ≤ 19831231
  /-- [s9] 원문: "소외 2에게 대금 71,000000원, 잔금수령일 같은 해 11.10.로 정하여 매도한 사실" -/
  f2 : w.transferPrice = some 71000000
  /-- [s9] 원문: "매매대금 56,500,000원, 잔금지급기일 같은 해 10.22.로 정하여 매수하였다가" -/
  f3 : w.acqPrice = some 56500000
  /-- [s9] 원문: "서울 성동구 (주소 생략). 대 78평" -/
  f4 : w.asset = .realty
  /-- [s9] 원문: "일단 자기 앞으로 등기명의를 이전받아 매수인 앞으로 등기를 넘겨준 사실" -/
  f5 : w.unregistered = false
  /-- [s9] 원문: "기준시가에 의하지 아니하고 실지거래가액에 의하여 그것을 산정한 조치" -/
  f6 : w.assessed = .actual
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.assessDate = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고가 이 사건 부동산을 투기의 목적으로 취득하였다가 다시 판 것이라고 보지 않을 수 없으므로" -/
  a1 : w.directiveDeal

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : StdEra w ∧ Found w ∧ DecLacks w 12767 19890801 := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f1
  refine ⟨⟨?_, ?_, Or.inl hf.f4⟩, ⟨⟨_, hf.f2⟩, ⟨_, hf.f3⟩⟩, ?_⟩
  · simp only [LawHas, Has, hd]; omega
  · simp only [LawLacks, Lacks, hd]; omega
  · simp only [DecLacks, Lacks, hd]; omega

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19831110
    transferPrice := some 71000000
    acqPrice := some 56500000
    assessed := .actual
    directiveDeal := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨⟨19831110, rfl, by decide, by decide⟩, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C85Nu438
