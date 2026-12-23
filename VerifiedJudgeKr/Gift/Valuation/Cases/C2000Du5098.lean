import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2001-08-21 선고 2000두5098 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-08-21_2000두5098.md` (sha256 `3b357b87da9b6a4d…`).
문장 대장: `docs/inh60/ledger/2000두5098.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2000Du5098

namespace I1

/-!
## 쟁점 2000두5098-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "원심이 대화감정법인의 이 사건 토지에 대한 감정가액이 객관적으로 합리적인 방법으로 평가한 가액으로서 시가로 볼 수 있는지에 관하여 심리도 하지 아니한 채"

**미증명** (court_undetermined): 대법원은 시행령 제49조 제1항 각 호가 예시라는 법리만 밝히고, 대화감정법인의 감정가액이 객관적이고 합리적인 방법으로 평가한 가액으로서 시가인지는 원심이 심리하지 않았다는 이유로 파기환송했다. 보충적 평가가 적법한지(시가가 있는지)에 관한 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세및증여세법 제60조 제1항, 제2항" -/
  f1 : w.act = some .ietga
  /-- [s7] 원문: "망 소외인이 사망한 다음 상속세를 신고할 목적으로" -/
  f2 : w.cause = .inheritance
  /-- [s9] 원문: "보충적 평가방법에 의하여 이 사건 토지를 평가한 가액을 기준으로 한 피고의 이 사건 부과처분" -/
  f3 : w.method = .supplementary
  /-- [s9] 원문: "이 사건 토지를 평가한 가액" -/
  f4 : w.asset = .land
  /-- [s7] 원문: "원고들이 이 사건 토지에 대한 시가로 신고한 것은 망 소외인이 사망한 다음 상속세를 신고할 목적으로 1997. 10. 9. 대화감정법인에 평가를 의뢰하여 얻은 감정가액" -/
  f5 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.own = true ∧ e.forFiling = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    method := .supplementary
    asset := .land
    evidence := [{ kind := .appraisal, amount := 0, date := none, own := true, forFiling := some true }] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2000두5098-2 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s11] 원문: "이 사건 건물 중 4층 ○○○○○○○ 부분이 문화시설이 아닌 점포시설이라고 판단한 것은 정당하고, 거기에 상고이유에서 주장하는 바와 같은 용도지수 적용에 관한 법리오해의 위법이 없다"

**미증명** (rule_gap): 쟁점은 건물의 보충적 평가에서 4층 부분의 용도(문화시설인지 점포시설인지)에 따른 용도지수 적용이다. 규칙은 법 제61조 이하의 산식을 옮기지 않았고 w.suppApplied(보충적 평가방법 전체를 법령대로 적용했다)로만 받는데, 법원이 판단한 것은 다투어진 용도 구분 하나뿐이어서 w.suppApplied로 옮기면 구절보다 더 말하게 된다. 또 이 사건 건물에 대해 시가를 산정하기 어렵다는 것(HardToAssess w)과 과세관청이 건물을 보충적 평가방법으로 평가했다는 것을 직접 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세및증여세법 제60조 제1항, 제2항" -/
  f1 : w.act = some .ietga
  /-- [s7] 원문: "망 소외인이 사망한 다음 상속세를 신고할 목적으로" -/
  f2 : w.cause = .inheritance
  /-- [s11] 원문: "이 사건 건물 중 4층" -/
  f3 : w.asset = .building

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    asset := .building }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2000Du5098
