import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2013-12-26 선고 2011두20369 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-12-26_2011두20369.md` (sha256 `52dc9a02abe08cc7…`).
원심: 서울고등법원 2011-07-15 선고 2010누19036, precedent-kr `세무/하급심/서울고등법원_2011-07-15_2010누19036.md` (sha256 `f0bc6a67c5546876…`).
제1심: 서울행정법원 2010-05-14 선고 2009구합11201, precedent-kr `세무/하급심/서울행정법원_2010-05-14_2009구합11201.md` (sha256 `405b01f47e1acf69…`).
문장 대장: `docs/cit41/ledger/2011두20369.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2011Du20369

namespace I1

/-!
## 쟁점 2011두20369-1 — 보정용

법원의 결론: 과세처분이 위법하다
[s11] 원문: "피고의 주장을 배척한 것은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: exchange_own_value
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "포괄적 주식교환을 통하여 취득한 이 사건 포합주식" -/
  f1 : w.method = .exchange
  /-- [제1심 서울행정법원 2010-05-14 선고 2009구합11201 · b16] 원문: "이 사건 포합주식의 취득가액을 주식을 교환한 날인 2005. 8. 4. 당시의 원고 주식의 시가를 기준으로 산정한 다음"
  상급심에서 파기·배척되지 않음: 원심 a16이 제1심의 처분 경위를 인용했고 상고는 기각됐다. -/
  f2 : w.officeBasis = some .givenMarketValue

theorem holding (w : World) (hf : Findings w) : OfficeWrong w := by
  refine ⟨by simp [RentSettled, hf.f1], .givenMarketValue, .marketValue, hf.f2, by simp [basis, hf.f1], by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .exchange
    officeBasis := some .givenMarketValue }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.AssetCost.Cases.C2011Du20369
