import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1994-04-29 선고 93누20764 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-04-29_93누20764.md` (sha256 `efc182641ab45824…`).
문장 대장: `docs/pit_onehouse/ledger/93누20764.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C93Nu20764

namespace I1

/-!
## 쟁점 93누20764-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s12] 원문: "구주택과 신축된 주택과의 거주기간을 통산하면 3년 이상이 됨이 역수상 명백한 이 사건에서는 이 사건 신축건물과 이에 부수되는 토지의 양도로 인한 소득은 소득세법 제5조 제6호 (자)목, 같은법시행령 제15조 제3항 본문에 의하여 비과세 대상이 된다 할 것이다"

이 판결이 스스로 세운 법리로 증명함: common_area_split, rebuild_aggregate
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "구 소득세법시행령 (1993.12.31 대통령령 제14083호로 개정되기 전의 것) 제15조 제1항" -/
  f2 : w.decreeBefore = some 14083
  /-- [s9] 원문: "1990.6.1. 위 토지 및 신축건물을 타에 양도하고" -/
  f3 : w.transfer = some 19900601
  /-- [s9] 원문: "1988.4.20. 위 주택이 노후되어 철거하고 1989.1.27. 그 지상에 주상복합건물 366.62평방미터(근린생활시설 193.25평방미터, 주택 82.8평방미터, 보일러실 및 창고 90.57평방미터)를 신축하여" -/
  f4 : w.rebuilt = true
  /-- [s9] 원문: "1983.4.6. 원고가 서울 동작구 (주소 생략) 대 175평방미터 지상에 주택 127.53평방미터를 취득하여" -/
  f5 : w.priorAcquired = some 19830406
  /-- [s9] 원문: "1983.4.6. 원고가 서울 동작구 (주소 생략) 대 175평방미터 지상에 주택 127.53평방미터를 취득하여 계속 거주 중 1988.4.20. 위 주택이 노후되어 철거하고" -/
  f6 : w.priorResMonths = some 60
  /-- [s9] 원문: "1989.1.27. 그 지상에 주상복합건물 366.62평방미터(근린생활시설 193.25평방미터, 주택 82.8평방미터, 보일러실 및 창고 90.57평방미터)를 신축하여" -/
  f7 : w.acquired = some 19890127
  /-- [s9] 원문: "1989.1.27. 그 지상에 주상복합건물 366.62평방미터(근린생활시설 193.25평방미터, 주택 82.8평방미터, 보일러실 및 창고 90.57평방미터)를 신축하여 계속 거주하여 오다가 1990.5.1. 근린생활시설 중 82.8평방미터를 주택으로 용도변경한 후, 1990.6.1. 위 토지 및 신축건물을 타에 양도하고" -/
  f8 : w.resMonths = some 16
  /-- [s9] 원문: "1989.1.27. 그 지상에 주상복합건물 366.62평방미터(근린생활시설 193.25평방미터, 주택 82.8평방미터, 보일러실 및 창고 90.57평방미터)를 신축하여 계속 거주하여 오다가 1990.5.1. 근린생활시설 중 82.8평방미터를 주택으로 용도변경한 후" -/
  f9 : ∃ u, w.units = [{ area := 16560, use := .home }, { area := 11045, use := .business }, { area := 9057, use := u }]
  /-- [s12] 원문: "보일러실 및 창고가 근린생활시설 또는 주택의 어느 일방만을 위하여 사용되어 왔음을 인정할 아무런 자료도 없는" -/
  f10 : ∀ u, u ∈ w.units → u.area = 9057 → u.use = .common
  /-- [s9] 원문: "1990.6.1. 위 토지 및 신축건물을 타에 양도하고" -/
  f11 : w.subject = .house

theorem holding (w : World) (hf : Findings w) : Alone w → OneHouse w ∧ WholeByUnits w := by
  intro h1
  obtain ⟨u, hu⟩ := hf.f9
  have hc := hf.f10
  simp [hu] at hc
  subst hc
  refine ⟨⟨by simp [SubjectOk, hf.f11], single_of_alone w h1, 19900601, Or.inl ⟨hf.f3, Or.inr (by simp [Off, hf.f2, hf.f3])⟩, ?_⟩, by simp [Off, hf.f2, hf.f3], by simp [hu]⟩
  refine Or.inr (Or.inr (Or.inl ⟨by simp [On, hf.f2, hf.f3], by simp [Off, hf.f2, hf.f3], Or.inl ⟨?_, ?_⟩⟩))
  · exact Or.inr ⟨hf.f4, 60, hf.f6, Or.inl (by decide)⟩
  · exact ⟨19830406, Or.inr ⟨hf.f4, hf.f5⟩, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 14083
    transfer := some 19900601
    rebuilt := true
    priorAcquired := some 19830406
    priorResMonths := some 60
    acquired := some 19890127
    resMonths := some 16
    units := [{ area := 16560, use := .home }, { area := 11045, use := .business }, { area := 9057, use := .common }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ⟨.common, ?_⟩, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C93Nu20764
