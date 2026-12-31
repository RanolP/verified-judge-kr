import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2011-07-21 선고 2008두150 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-07-21_2008두150.md` (sha256 `849e1bcf8bfd1b02…`).
원심: 대전고등법원 2007-11-29 선고 2006누2747, precedent-kr `세무/하급심/대전고등법원_2007-11-29_2006누2747.md` (sha256 `c68c8552d1cb2c10…`).
문장 대장: `docs/cit52/ledger/2008두150.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2008Du150

namespace I1

/-!
## 쟁점 2008두150-1 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s14] 원문: "이는 특수관계자의 범위에 관한 법리를 오해하여 판단을 그르친 것으로서 판결 결과에 영향을 미쳤다고 할 것이다"

**미증명** (no_facts): 법원은 원심이 든 근거(소외인이 원고 주식 48.57%, 한독건설 주식 20% 보유)로는 한독건설이 제87조 제1항 제4호의 특수관계자가 될 수 없다는 법리 판단만 하고 파기환송했다. ¬ Related w를 끌어내려면 원고 기준으로 한독건설에 다른 관계가 없어야 하는데, 다른 관계가 없다거나 한독건설이 원고의 특수관계자가 아니라고 말하는 구절이 다수의견에 없다. 경제적 합리성이나 시가에 관한 판단도 없다. 원심이 든 20% 출자 관계가 제4호에 해당하지 않고 상대방 기준 관계(쌍방관계)는 이 시행령에서 쓰이지 않는다는 점은 부분 증명했다. 원심(2006누2747) 판결문도 소외인(제1심 공동원고)의 원고 주식 48.57%, 한독건설 주식 20%(40,000주) 보유만을 특수관계의 근거로 들었고(a80~a86), 원고 기준으로 한독건설에 다른 관계가 없다고 인정한 구절은 없다. 원심의 특수관계·저가양도·경제적 합리성 판단은 대법원이 파기한 판단이거나 판단하지 않은 부분이어서 쓰지 않았다. 이 쟁점은 주식양도와 금원대여를 함께 다루므로 원심 처분 경위의 주식 양도일·양도가액(a29)은 한 거래의 값으로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2010. 12. 30. 법률 제10423호로 개정되기 전의 것) 제52조 제1항" -/
  f1 : w.lawBefore = some 10423
  /-- [m1] 원문: "구 법인세법 시행령(2002. 12. 30. 대통령령 제17826호로 개정되기 전의 것) 제87조 제1항" -/
  f2 : w.decreeBefore = some 17826
  /-- [s14] 원문: "소외인이 1999 내지 2001 사업연도 기간 동안 원고의 발행주식 48.57%와 한독건설 주식회사(이하 ‘한독건설’이라 한다)의 발행주식 20%를 소유하였다" -/
  f3 : ∃ b d, Tie.investee (some 200) b d ∈ w.tiesFromTaxpayer
  /-- [s14] 원문: "소외인이 1999 내지 2001 사업연도 기간 동안 원고의 발행주식 48.57%와 한독건설 주식회사(이하 ‘한독건설’이라 한다)의 발행주식 20%를 소유하였다" -/
  f4 : ∃ r b d, 485 ≤ r ∧ r ≤ 486 ∧ Tie.investee (some r) b d ∈ w.tiesFromCounterparty

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ Bidirectional w ∧ ∀ b d, ¬ TieQualifies w (.investee (some 200) b d) := by
  have _ := hf.f3
  refine ⟨?_, ?_⟩
  · simp [Bidirectional, decreeHas, hf.f2]
  · intro b d
    simp [TieQualifies, Investee35, InvesteeNoRatio, NewControl, Art2, NewDecree, decreeHas, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10423
    decreeBefore := some 17826
    tiesFromTaxpayer := [.investee (some 200)]
    tiesFromCounterparty := [.investee (some 485)] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨0, false, by simp [model]⟩, ⟨485, 0, false, by omega, by omega, by simp [model]⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2008Du150
