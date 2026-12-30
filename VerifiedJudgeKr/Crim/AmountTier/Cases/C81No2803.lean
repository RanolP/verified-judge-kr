import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울고등법원 1986-11-28 선고 81노2803 (특정범죄가중처벌등에관한법률위반피고사건)

원문: precedent-kr `형사/하급심/서울고등법원_1986-11-28_81노2803.md` (sha256 `e6d56561a44e0672…`).
문장 대장: `docs/agg3/ledger/81노2803.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C81No2803

namespace I1

/-!
## 쟁점 81노2803-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s238] 원문: "제8조 제1항 제1호"

**미증명** (rule_gap): 이 판결은 스스로 판결한 사실심인데 그 선고일이 대장 문장에 없고 제1심 선고일도 적혀 있지 않아 lowerOn이 비며, 그러면 뒤의 시행본이 더 가벼울 수 있어 Applies가 서지 않는다. 또 피고인이 행위자인지 신분 없는 공범인지(outsider)를 법원이 가리지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s238] 원문: "특정범죄가중처벌등에 관한 법률(1980.12.18. 법률 제3280호로서 개정) 제8조 제1항 제1호" -/
  f1 : w.law = .tax
  /-- [s240] 원문: "조세범처벌법(1980.12.31. 법률 제3353호 : 이하 현행 조세범처벌법이라 한다) 제9조 제1항 제1" -/
  f2 : w.base = some .taxEvasion
  /-- [s144] 원문: "위 소득금액에 대한 법인세 125,254,442원을 포탈하고" -/
  f3 : ∃ p, w.acts = [⟨.cash 125254442, .self, none, none, p⟩]
  /-- [s144] 원문: "위 소득금액에 대한 법인세 125,254,442원을 포탈하고" -/
  f4 : w.exhaustive = true
  /-- [s77] 원문: "그 포탈범행이 1974.3.7.경 기수가 되기 이전에" -/
  f5 : w.year = some 1974
  /-- [s77] 원문: "그 포탈범행이 1974.3.7.경 기수가 되기 이전에" -/
  f6 : ∀ a ∈ w.acts, a.period = some (.on 19740307)
  /-- [s77] 원문: "그 포탈범행이 1974.3.7.경 기수가 되기 이전에" -/
  f7 : w.endedOn = some 19740307
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.lowerOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s49] 원문: "을 제외한 나머지 범죄사실을 인정할 수 있고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w ∧ yearSum 1974 w.acts = some 125254442 ∧ (lightest w.law 19740307 19801218 125254442).map (·.num) = some 1 := by
  obtain ⟨p, hp⟩ := hf.f3
  have h6 := hf.f6
  rw [hp] at h6
  have hq : p = some (.on 19740307) := by simpa using h6
  subst hq
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], ?_, ?_⟩
  · rw [hp]
    decide
  · rw [hf.f1]
    decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    baseCrime := True
    acts := [⟨.cash 125254442, .self, none, none, some (.on 19740307)⟩]
    exhaustive := true
    year := some 1974
    endedOn := some 19740307 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 81노2803-2 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s116] 원문: "개정법률 제8조 제1항 제2호에 해당하고"

**미증명** (no_facts): 법인세와 법인영업세의 납부기한(기수일)이 적혀 있지 않아 어느 해에 기수가 되었는지 정할 수 없다. 규칙과의 충돌: 법원은 "연간"을 납세의무자인 회사별·사업연도별로 세었다(s93, s97). 규칙은 기수일이 속한 역년으로 세고 신분 없는 공범(outsider)이 아니면 납세의무자를 가리지 않고 합한다. 이 판결은 스스로 판결한 사실심인데 그 선고일이 대장 문장에 없고 제1심 선고일도 적혀 있지 않아 lowerOn이 비며, 그러면 뒤의 시행본이 더 가벼울 수 있어 Applies가 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s249] 원문: "특정범죄가중처벌등에 관한 법률 제8조 제1항 제2호" -/
  f1 : w.law = .tax
  /-- [s250] 원문: "조세범처벌법 제9조 제1항 1" -/
  f2 : w.base = some .taxEvasion
  /-- [s150] 원문: "법인세 금 42,407,302원, 법인영업세 금 2,509,258원" -/
  f3 : w.acts = [⟨.cash 42407302, .self, none, none, none⟩, ⟨.cash 2509258, .self, none, none, none⟩]
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.lowerOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s49] 원문: "을 제외한 나머지 범죄사실을 인정할 수 있고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w ∧ (lightest w.law 19801218 19801218 (sumActs w.acts)).map (·.num) = some 2 := by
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
    acts := [⟨.cash 42407302, .self, none, none, none⟩, ⟨.cash 2509258, .self, none, none, none⟩] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 81노2803-3 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s265] 원문: "판시 소위중 제1,2 및 3의 (나)의 특정범죄가중처벌등에 관한 법률위반죄에 대하여는 소정형중 유기징역형을"

**미증명** (no_facts): 각 세목의 납부기한(기수일)이 적혀 있지 않아 어느 해에 기수가 되었는지 정할 수 없다. 규칙과의 충돌: 법원은 "연간"을 납세의무자인 회사별·사업연도별로 세었다(s93, s97). 규칙은 기수일이 속한 역년으로 세고 신분 없는 공범(outsider)이 아니면 납세의무자를 가리지 않고 합한다. 이 판결은 스스로 판결한 사실심인데 그 선고일이 대장 문장에 없고 제1심 선고일도 적혀 있지 않아 lowerOn이 비며, 그러면 뒤의 시행본이 더 가벼울 수 있어 Applies가 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s265] 원문: "3의 (나)의 특정범죄가중처벌등에 관한 법률위반죄" -/
  f1 : w.law = .tax
  /-- [s240] 원문: "조세범처벌법(1980.12.31. 법률 제3353호 : 이하 현행 조세범처벌법이라 한다) 제9조 제1항 제1" -/
  f2 : w.base = some .taxEvasion
  /-- [s158] 원문: "법인세 금 60,186,888원, 법인영업세 금 1,510,904원, 물품세 금 8,168,128원" -/
  f3 : w.acts = [⟨.cash 60186888, .self, none, none, none⟩, ⟨.cash 1510904, .self, none, none, none⟩, ⟨.cash 8168128, .self, none, none, none⟩]
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.lowerOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s49] 원문: "을 제외한 나머지 범죄사실을 인정할 수 있고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w ∧ (lightest w.law 19801218 19801218 (sumActs w.acts)).map (·.num) = some 1 := by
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
    acts := [⟨.cash 60186888, .self, none, none, none⟩, ⟨.cash 1510904, .self, none, none, none⟩, ⟨.cash 8168128, .self, none, none, none⟩] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 81노2803-4 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s118] 원문: "위 개정법률 제8조 제1항의 어느 호에도 해당되지 아니하므로"

**미증명** (no_facts): 법인세·법인영업세의 납부기한(기수일)이 적혀 있지 않아 어느 해에 기수가 되었는지 정할 수 없다. 규칙과의 충돌: 법원은 "연간"을 납세의무자인 회사별·사업연도별로 세었다(s93, s97). 규칙은 기수일이 속한 역년으로 세고 신분 없는 공범(outsider)이 아니면 납세의무자를 가리지 않고 합한다. 물품세는 매월분을 다음 달 말일까지 내므로(s94) 1973년 12월분은 규칙으로는 1974년에 기수가 된다. 이 판결은 스스로 판결한 사실심인데 그 선고일이 대장 문장에 없고 제1심 선고일도 적혀 있지 않아 lowerOn이 비며, 그러면 뒤의 시행본이 더 가벼울 수 있어 Applies가 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s118] 원문: "위 개정법률 제8조 제1항" -/
  f1 : w.law = .tax
  /-- [s119] 원문: "조세범처벌법 제9조 제1항의 제3호에 의하여 처벌하여야 할 범죄" -/
  f2 : w.base = some .taxEvasion
  /-- [s157] 원문: "법인세 금 1,579,640원, 법인영업세 금 1,367,926원, 물품세 금 14,352,930원" -/
  f3 : w.acts = [⟨.cash 1579640, .self, none, none, none⟩, ⟨.cash 1367926, .self, none, none, none⟩, ⟨.cash 14352930, .self, none, none, none⟩]
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.lowerOn = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w ∧ lightest w.law 19801218 19801218 (sumActs w.acts) = none := by
  refine ⟨by simp [Covered, hf.f1, hf.f2], ?_⟩
  rw [hf.f1, hf.f3]
  decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    acts := [⟨.cash 1579640, .self, none, none, none⟩, ⟨.cash 1367926, .self, none, none, none⟩, ⟨.cash 14352930, .self, none, none, none⟩] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I4

end VJK.Crim.AmountTier.Cases.C81No2803
