import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1986-09-23 선고 86누200 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-09-23_86누200.md` (sha256 `2909f1c30bda52fe…`).
문장 대장: `docs/inh60/ledger/86누200.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C86Nu200

namespace I1

/-!
## 쟁점 86누200-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s18] 원문: "원심이 이 사건 증여재산의 증여당시 현황에 의한 가액은 위 감정가액에 의하여야 하고 지방세법상의 과세시가표준액에 의할 것이 아니라고 판단한 조치는 정당하며"

**미증명** (rule_gap): Lawful w(시가 평가)는 과세관청이 쓴 감정가액이 MarketValue일 것을 요구하고, 구법 사건에서는 general 생성자뿐이어서 sound(객관적 교환가치 반영)와 Stable(가격시점이 평가기준일이거나 가격변동 없음)이 필요하다. 법원의 판단(s17)은 '부동산시가가 상승세였으므로 50여일 전 감정가액은 증여 당시 시가보다 높다고 할 수 없고, 그 사이 시가 하락의 특단의 사정이 없으니 증여 당시 시가로 본다'는 것이다. 이는 가격변동이 없다(stable)는 판단이 아니라 오히려 상승을 전제로 '납세자에게 불리하지 않다'는 논리이고, 규칙에는 이 법리(평가기준일 전 가액이 그 뒤 하락 없이 시가 이하이면 시가로 쓸 수 있다)가 없다. stable로 옮기면 구절보다 넓다. 감정이 객관적·합리적이라는 판단(sound) 구절도 따로 없다(s16은 감정 경위의 사실). '이를 증여당시의 시가로 봄이 상당'(s17)을 MarketValue 판단 전제로 받으면 결론을 되풀이하는 것이어서 받지 않았다. 과세관청이 쓴 가액이 그 감정가액 하나뿐이라는 닫힌 사실도 어휘로 옮기지 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1981.12.31 법률제3474호로 개정되기 전의 것) 제34조의 5" -/
  f1 : w.act = some .old
  /-- [s16] 원문: "그 증여일자인 1979.5.28" -/
  f2 : w.cause = .gift
  /-- [s16] 원문: "그 증여일자인 1979.5.28" -/
  f3 : w.baseDate = 19790528
  /-- [s16] 원문: "피고가 증여재산의 가액평가를 위 감정가액에 의하였다는 것인바" -/
  f4 : w.method = .market
  /-- [s16] 원문: "그 증여일자인 1979.5.28보다 불과 50여일 앞선 4.6자로 한국감정원이 증여재산인 대지와 공장건물에 관하여 인근시가 입지조건, 토지상황 및 효용성 등을 참작하여 그 시가를 감정한 바 있어, 피고가 증여재산의 가액평가를 위 감정가액에 의하였다는 것인바" -/
  f5 : ∃ e, e ∈ w.used ∧ e.kind = .appraisal ∧ e.own = true ∧ e.date = some 19790406

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    baseDate := 19790528
    method := .market
    used := [{ kind := .appraisal, amount := 0, date := some 19790406, own := true }] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C86Nu200
