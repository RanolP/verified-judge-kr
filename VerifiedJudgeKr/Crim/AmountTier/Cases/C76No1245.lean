import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울고등법원 1977-11-30 선고 76노1245 (특정범죄가중처벌등에관한법률위반등피고사건)

원문: precedent-kr `형사/하급심/서울고등법원_1977-11-30_76노1245.md` (sha256 `a0029ca1337651e4…`).
문장 대장: `docs/agg3/ledger/76노1245.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C76No1245

namespace I1

/-!
## 쟁점 76노1245-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s72] 원문: "각각 포괄하여 특정범죄가중처벌등에관한법률 제8조 제1항 제1호"

**미증명** (rule_gap): 규칙과의 충돌(호는 같다): 법원은 다섯 회사의 1972. 12.부터 1974. 12.까지의 포탈을 연도를 나누지 않고 모두 포괄하여 하나의 제8조 위반죄로 보았다. 규칙은 기수가 된 역년마다 한 죄로 센다. 각 세목의 기수일도 적혀 있지 않다. 이 판결은 스스로 판결한 사실심인데 그 선고일이 대장 문장에 없고 제1심 선고일도 적혀 있지 않아 lowerOn이 비며, 그러면 뒤의 시행본이 더 가벼울 수 있어 Applies가 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s72] 원문: "특정범죄가중처벌등에관한법률 제8조 제1항 제1호" -/
  f1 : w.law = .tax
  /-- [s72] 원문: "조세범처벌법 제9조 제1항 제1호, 제3호" -/
  f2 : w.base = some .taxEvasion
  /-- [s58] 원문: "위 소득금액에 대한 법인세 125,254,442원을 포탈하고" -/
  f3 : ∃ a ∈ w.acts, a.gain = .cash 125254442
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.lowerOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s44] 원문: "원심이 유죄로 인정한 각 범죄사실은 물론 각 피고인( 피고인 3 제외)의 포탈세액의 인정과 계산에 아무런 잘못이 없고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w ∧ ∃ a ∈ w.acts, (lightest w.law 19740302 19740302 a.gain.value).map (·.num) = some 1 := by
  obtain ⟨a, hm, hg⟩ := hf.f3
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], a, hm, ?_⟩
  rw [hf.f1, hg]
  decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    baseCrime := True
    acts := [⟨.cash 125254442, .self, none, none, none⟩, ⟨.cash 48825948, .self, none, none, none⟩, ⟨.cash 89473063, .self, none, none, none⟩] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 76노1245-2 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s72] 원문: "각각 포괄하여 특정범죄가중처벌등에관한법률 제8조 제1항 제1호"

**미증명** (rule_gap): 규칙과의 충돌: 법원은 1972. 12. 1.부터 1974. 11. 30.까지 두 사업연도의 포탈을 합쳐 하나의 제8조 위반죄로 보았다. 규칙은 기수가 된 역년마다 한 죄로 세는데, 본문은 두 사업연도의 합계만 적고 연도별 세액과 기수일을 적지 않아 규칙으로는 연간 액수를 정할 수 없다. 이 판결은 스스로 판결한 사실심인데 그 선고일이 대장 문장에 없고 제1심 선고일도 적혀 있지 않아 lowerOn이 비며, 그러면 뒤의 시행본이 더 가벼울 수 있어 Applies가 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s72] 원문: "특정범죄가중처벌등에관한법률 제8조 제1항 제1호" -/
  f1 : w.law = .tax
  /-- [s72] 원문: "조세범처벌법 제9조 제1항 제1호, 제3호" -/
  f2 : w.base = some .taxEvasion
  /-- [s59] 원문: "국세 합계 48,825,948원을 포탈하고" -/
  f3 : w.acts = [⟨.cash 48825948, .self, none, none, none⟩]
  /-- [s59] 원문: "각 과세기간별, 세목별 과세표준을 누락하고" -/
  f4 : w.multi = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.lowerOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s44] 원문: "원심이 유죄로 인정한 각 범죄사실은 물론 각 피고인( 피고인 3 제외)의 포탈세액의 인정과 계산에 아무런 잘못이 없고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w ∧ (lightest w.law 19741130 19741130 (sumActs w.acts)).map (·.num) = some 1 := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], ?_⟩
  rw [hf.f1, hf.f3]
  decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    baseCrime := True
    acts := [⟨.cash 48825948, .self, none, none, none⟩]
    multi := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C76No1245
