import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1993-03-09 선고 92누11282 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-03-09_92누11282.md` (sha256 `04e958330794333b…`).
문장 대장: `docs/pit96/ledger/92누11282.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C92Nu11282

namespace I1

/-!
## 쟁점 92누11282-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s11] 원문: "이 사건 토지거래에 대하여는 실지거래가액에 의하여 양도차익을 산정하여야 한다고 본 결론은 정당하므로"

**미증명** (no_facts): Lawful w(실지거래가액 과세)에는 w.assessed = .actual, EraB w, DealKind.specUnfair(w.largeScale, w.unfairMeans), Found w, ¬ DealExcluded w가 필요하다. 판결문에는 (1) 결정일도 시행령의 개정 표기도 없어 Dec1996Off w(따라서 EraB w)를 세울 수 없고(참조조문·본문 모두 '소득세법시행령 제170조 제4항 제2호 (마)목'이라고만 적었다), (2) 이 사건 토지가 국세청장이 정한 일정규모 이상이라는 구절이 없고, (3) 실지취득가액을 인정한 구절이 없고, (4) 피고가 실지거래가액으로 과세했다는 구절이 직접 나오지 않으며, (5) 투기성 유무에 관한 이 법원의 판단 구절이 없다(원심의 '투기거래로서'만 있다). 기준시가 원칙 시기이고 1989. 8. 1. 이후 양도분이라는 점만 부분 증명했다. 관계 법령 위반(w.unfairMeans)은 판단 전제로 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1989.9.27. 그들 공유인 이 사건 토지를 금 965,000,000원에 양도하고서도" -/
  f1 : w.transferDate = some 19890927
  /-- [s9] 원문: "그들 공유인 이 사건 토지" -/
  f2 : w.asset = .realty
  /-- [s9] 원문: "이 사건 토지를 금 965,000,000원에 양도하고서도" -/
  f3 : w.transferPrice = some 965000000
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.assessDate = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이는 소득세법시행령 제170조 제4항 제2호 (마)목 소정의 “부동산을 양도함에 있어 관계 법령을 위반한 경우”에 해당한다 할 것이므로" -/
  a1 : w.unfairMeans

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : StdEra w ∧ DecHas w 12767 19890801 := by
  exact ⟨⟨by simp [LawHas, Has, hf.f1], by simp [LawLacks, Lacks, hf.f1], Or.inl hf.f2⟩, by simp [DecHas, Has, hf.f1]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19890927
    transferPrice := some 965000000
    unfairMeans := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C92Nu11282
