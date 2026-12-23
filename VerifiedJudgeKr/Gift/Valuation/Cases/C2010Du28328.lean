import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2012-06-14 선고 2010두28328 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-06-14_2010두28328.md` (sha256 `edd18ccce00ffb1e…`).
문장 대장: `docs/inh60/ledger/2010두28328.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2010Du28328

namespace I1

/-!
## 쟁점 2010두28328-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s14] 원문: "이러한 원심의 판단에는 양도소득의 부당행위계산 부인에 있어 시가의 산정에 관한 법리 등을 오해하여 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 소급감정가액도 시가가 될 수 있다는 법리를 밝히고, 양도 뒤의 건축 관련 사정이 양도 당시 지가 형성에 영향을 미쳤는지 심리하지 않았다는 이유로 원심(처분 위법)을 파기환송했다. 감정가액 평균액이 객관적 교환가치를 반영하는지(sound), 처분이 적법한지는 판단하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s9] 원문: "이 사건 토지의 양도일인 2006. 9. 8.을 평가기준일로 하여" -/
  f2 : w.baseDate = 20060908
  /-- [s9] 원문: "이 사건 토지를 개별공시지가에 따라 산정한 양도가액 5,150,000,000원에 양도한 후" -/
  f3 : w.asset = .land
  /-- [s9] 원문: "소급산정한 가액의 평균액인 7,570,827,000원을 시가로 보아 부과금액을 871,713,390원으로 감액하여 고지한 사실" -/
  f4 : w.method = .market
  /-- [s9] 원문: "한국감정원과 주식회사 중앙감정평가법인(이하 ‘중앙감정’이라 한다)이 2009. 2. 5. 이 사건 토지의 양도일인 2006. 9. 8.을 평가기준일로 하여 소급산정한 가액의 평균액인 7,570,827,000원을 시가로 보아" -/
  f5 : ∃ e, e ∈ w.used ∧ e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some 20060908 ∧ e.appraisers = 2 ∧ e.amount = 7570827000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    baseDate := 20060908
    asset := .land
    method := .market
    used := [{ kind := .appraisal, amount := 7570827000, date := none, own := true, asOf := some 20060908, appraisers := 2 }] }

theorem consistent : Findings model := by
  refine ⟨rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl, rfl, rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2010Du28328
