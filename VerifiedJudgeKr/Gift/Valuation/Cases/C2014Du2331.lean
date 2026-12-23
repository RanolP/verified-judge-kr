import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2020-04-29 선고 2014두2331 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-04-29_2014두2331.md` (sha256 `fc98fd016f5236dc…`).
문장 대장: `docs/inh60/ledger/2014두2331.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2014Du2331

namespace I3

/-!
## 쟁점 2014두2331-3 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s27] 원문: "원심의 이러한 판단에 상고이유 주장과 같이 증여세 과세가액의 산정에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 과세관청이 이 사건 각 주식을 어떤 방법으로 평가했는지(w.method), 법 제63조 제1항 제1호 (나)목의 평가방법(평가기준일 전후 각 2월간 기준가격의 평균액)을 법령대로 적용했는지(w.suppApplied)를 말하는 구절이 없다. s25는 법령 내용이고, s26은 시세조종으로 형성된 시가를 기준으로 하는 것이 위법하다는 주장을 배척했다는 것뿐이다. 주식마다 명의개서일이 달라 평가기준일도 하나로 옮기지 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제41조의2 제1항(현행 제45조의2 제1항 참조), 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s12] 원문: "각 증여세 및 가산세를 부과하는 처분" -/
  f2 : w.cause = .gift
  /-- [s26] 원문: "이 사건 각 주식은 코스닥상장주식으로서" -/
  f3 : w.asset = .listedShare

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : DeemedMarket w := by
  exact ⟨by simp [NewLaw, hf.f1], hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    asset := .listedShare }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.Valuation.Cases.C2014Du2331
