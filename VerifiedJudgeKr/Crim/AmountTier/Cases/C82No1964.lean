import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울고등법원 1982-10-15 선고 82노1964 (특정범죄가중처벌등에관한법률위반등피고사건)

원문: precedent-kr `형사/하급심/서울고등법원_1982-10-15_82노1964.md` (sha256 `4b3b77b48ea7a817…`).
문장 대장: `docs/agg3/ledger/82노1964.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C82No1964

namespace I1

/-!
## 쟁점 82노1964-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s73] 원문: "특가법 제8조 제1항 제2호"

**미증명** (rule_gap): 규칙과의 충돌(호는 같다): 법원은 1981. 1. 29.에 환급받은 제2기 확정신고분도 과세기간이 1980년이라는 이유로 1980년의 연간 포탈세액에 넣어 47,784,244원으로 보았다. 규칙은 기수가 된 역년으로 나누므로 1980년은 34,158,843원, 1981년은 13,625,401원의 별개의 죄가 되고, 이는 이 판결이 파기한 원심의 계산이다. 이 판결은 스스로 판결한 사실심인데 그 선고일이 대장 문장에 없고 제1심 선고일도 적혀 있지 않아 lowerOn이 비며, 그러면 뒤의 시행본이 더 가벼울 수 있어 Applies가 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s73] 원문: "위 특가법 제8조 제1항 제2호" -/
  f1 : w.law = .tax
  /-- [s74] 원문: "조세범처벌법 제9조 제1항에 의하여 처단하기로 하고" -/
  f2 : w.base = some .taxEvasion
  /-- [s14] 원문: "제1기 예정신고후 14,584,282원, 제1기 확정신고후 5,749,464원, 제2기 예정신고후 13,825,097원 및 제2기 확정신고후 13,625,401원의 각 부가가치세금을 4회에 걸쳐 부정환급받은 사실을 인정한" -/
  f3 : w.acts.map (·.gain) = [.cash 14584282, .cash 5749464, .cash 13825097, .cash 13625401]
  /-- [s16] 원문: "그 다음해인 1981. 1. 29.에 환급받은 제2기 확정신고 후의 부정환급분" -/
  f4 : ∃ a ∈ w.acts, a.gain = .cash 13625401 ∧ a.period = some (.on 19810129)
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.lowerOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "피고인의 조세포탈과 뇌물공여의 각 공소사실을 충분히 인정할 수 있고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w ∧ sumActs w.acts = 47784244 ∧ (lightest w.law 19800430 19801218 (sumActs w.acts)).map (·.num) = some 2 := by
  have h : sumActs w.acts = 47784244 := by
    have e : sumActs w.acts = ((w.acts.map (·.gain)).map Gain.value).sum := by simp [sumActs, List.map_map, Function.comp_def]
    rw [e, hf.f3]
    decide
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], h, ?_⟩
  rw [hf.f1, h]
  decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    baseCrime := True
    acts := [⟨.cash 14584282, .self, none, none, none⟩, ⟨.cash 5749464, .self, none, none, none⟩, ⟨.cash 13825097, .self, none, none, none⟩, ⟨.cash 13625401, .self, none, none, some (.on 19810129)⟩] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C82No1964
