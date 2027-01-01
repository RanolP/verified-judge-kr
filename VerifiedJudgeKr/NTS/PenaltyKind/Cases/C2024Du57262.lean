import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2025-02-27 선고 2024두57262 (종합소득세부과처분등취소청구의소[구 국세기본법(2013. 6. 7. 법률 제11873호로 개정되기 전의 것, 이하 ‘구 국세기본법’) 제47조의3 제2항 제2호에 따른 가산세의 부과제척기간 도과 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2025-02-27_2024두57262.md` (sha256 `b3682c7869ae650d…`).
원심: 서울고등법원 2024-09-06 선고 2021누54981, precedent-kr `세무/하급심/서울고등법원_2024-09-06_2021누54981.md` (sha256 `07edbc34ff033038…`).
문장 대장: `docs/nts47/ledger/2024두57262.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2024Du57262

namespace I1

/-!
## 쟁점 2024두57262-1 — 검증용(사후 검증)

법원의 결론: 위법
[s13] 원문: "5년의 부과제척기간이 경과한 후에 이루어진 것으로서 위법하다고 판단한 것은 정당하다"

이 판결이 스스로 세운 법리로 증명함: zeroRatePenaltyFiveYears
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고들에 대한 부가가치세 영세율과세표준 부정과소신고가산세 부과처분" -/
  f1 : w.kind = some .zeroRateBase
  /-- [원심 서울고등법원 2024-09-06 선고 2021누54981 · a58] 원문: "각 신고기한의 다음 날인 2012. 7. 26.과 2013. 7. 26."
  상급심이 수긍함: [s13] "5년의 부과제척기간이 경과한 후에 이루어진 것으로서 위법하다고 판단한 것은 정당하다" -/
  f2 : w.dayAfterFilingDeadline = some 20130726
  /-- [원심 서울고등법원 2024-09-06 선고 2021누54981 · a58] 원문: "그 후인 2018. 8. 1. 이루어진 원고 회사에 대한 부가가치세 가산세 부과처분"
  상급심이 수긍함: [s13] "5년의 부과제척기간이 경과한 후에 이루어진 것으로서 위법하다고 판단한 것은 정당하다" -/
  f3 : w.assessedOn = some 20180801

theorem holding (w : World) (hf : Findings w) : PeriodFiveExpired w := by
  exact ⟨⟨_, hf.f1, rfl⟩, 20130726, 20180801, hf.f2, hf.f3, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .zeroRateBase
    dayAfterFilingDeadline := some 20130726
    assessedOn := some 20180801 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.PenaltyKind.Cases.C2024Du57262
