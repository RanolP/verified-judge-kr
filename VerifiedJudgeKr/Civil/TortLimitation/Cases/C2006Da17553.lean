import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2013-07-12 선고 2006다17553 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2013-07-12_2006다17553.md` (sha256 `eff4b55d4e3da5d3…`).
문장 대장: `docs/tort766/ledger/2006다17553.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2006Da17553

namespace I3

/-!
## 쟁점 2006다17553-3 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s77] 원문: "위 규정에 따른 피고들의 소멸시효 항변을 위와 같은 이유로 배척한 조치는 정당하고"

**미증명** (vocab_gap): 원심이 인정하고 대법원이 수긍한 것은 '고엽제후유증환자 등록을 마칠 무렵' 손해를 현실적·구체적으로 인식했고 '등록을 마친 날부터 3년이 경과하기 전에' 가압류를 신청하거나 소를 제기했다는 것이다(s76, s77). 등록일을 담을 World 필드가 없고 선정자별 등록일도 판결문에 없어, 이 상대적 사실을 knewOn의 날짜 명제로 옮길 수 없다. 장기시효(s84, s85)는 발병 시기에 관한 피고들의 증명이 없다는 이유로 배척된 것이어서 '불법행위를 한 날'(tortOn)에 관한 인정이 없다(증명책임에 따른 배척은 ¬ LongLapsed w의 전제가 되지 못한다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s77] 원문: "위 가압류신청일(1999. 5. 4.)이나 이 사건 소제기일(1999. 9. 30.)" -/
  f1 : w.claimDate = some 19990504 ∨ w.claimDate = some 19990930
  /-- [s90] 원문: "고엽제 제조회사인 피고들" -/
  f2 : w.debtor = .privateParty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19990504 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2006다17553-4 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s94] 원문: "위 선정자들에 대한 피고들의 소멸시효 항변을 배척한 결론은 정당하고"

**미증명** (vocab_gap): DefenseBarred w에는 장애 해소일 d와 권리행사일 c 사이에 c ≤ addYears d 3(Timely.special)이 필요하다. 법원은 선정자들이 등록 후 '상당한 기간 내에 권리행사를 한 것'이라고 평가했을 뿐(s93) 선정자별 등록일을 적지 않았고, 등록일을 담을 World 필드도 없다. '상당한 기간 내'라는 평가를 그대로 전제로 받으면 결론을 되풀이하는 것이어서 받지 않았다. 장애사유가 있다가 해소되었다는 판단과 매우 특수한 사정이 있다는 판단만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s77] 원문: "위 가압류신청일(1999. 5. 4.)이나 이 사건 소제기일(1999. 9. 30.)" -/
  f1 : w.claimDate = some 19990504 ∨ w.claimDate = some 19990930
  /-- [s90] 원문: "고엽제 제조회사인 피고들" -/
  f2 : w.debtor = .privateParty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s93] 원문: "매우 특수한 사정이 있었고" -/
  a1 : w.specialDelay
  /-- [s91] 원문: "손해배상청구권의 존재에 관하여 인식할 수 있게 되기까지는 이들에게 객관적으로 피고들을 상대로 고엽제 피해와 관련한 손해배상청구권을 행사할 것을 기대하기 어려운 장애사유가 있었다고 봄이 상당하다" -/
  a2 : ∃ d, w.barLiftedOn d

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.specialDelay ∧ ∃ d, ReliefOn w d := by
  obtain ⟨d, hd⟩ := ha.a2
  exact ⟨ha.a1, d, Or.inl hd⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19990504
    specialDelay := True
    barLiftedOn := fun d => d = 19970101 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · simp [model, World.base]
  · simp [model, World.base]
  · simp [model, World.base]
  · exact ⟨19970101, by simp [model, World.base]⟩

#assert_no_extra_axioms consistent

end I4

namespace I5

/-!
## 쟁점 2006다17553-5 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s97] 원문: "이들에 대한 피고들의 소멸시효 항변은 권리남용에 해당한다고 할 수 없다"

**미증명** (vocab_gap): LateAfterRelief w에는 장애 해소일 d와 권리행사일 c 사이에 addYears d 3 < c가 필요하다. 판결문은 '고엽제후유증환자로 등록한 날부터 3년이 경과한 후에' 가압류를 신청하거나 소를 제기했다는 사실을 인정하지만(s96) 선정자별 등록일을 적지 않았고, 등록일을 담을 World 필드가 없어 이 상대적 사실을 옮길 수 없다. s97의 '그때부터 3년이 경과한 후에야 … 권리행사를 한 것'을 barLiftedOn과 묶어 한 판단 전제로 받으면 목표(LateAfterRelief)를 그대로 되풀이하는 것이어서 받지 않았다. 장애가 해소된 날이 있다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s77] 원문: "위 가압류신청일(1999. 5. 4.)이나 이 사건 소제기일(1999. 9. 30.)" -/
  f1 : w.claimDate = some 19990504 ∨ w.claimDate = some 19990930
  /-- [s90] 원문: "고엽제 제조회사인 피고들" -/
  f2 : w.debtor = .privateParty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s97] 원문: "객관적으로 권리행사를 기대하기 어려운 장애사유도 소멸하였다고 할 것인데" -/
  a1 : ∃ d, w.barLiftedOn d

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ d, ReliefOn w d := by
  obtain ⟨d, hd⟩ := ha.a1
  exact ⟨d, Or.inl hd⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19990930
    barLiftedOn := fun d => d = 19950101 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩
  · simp [model, World.base]
  · simp [model, World.base]
  · exact ⟨19950101, by simp [model, World.base]⟩

#assert_no_extra_axioms consistent

end I5

namespace I6

/-!
## 쟁점 2006다17553-6 — 보정용

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s79] 원문: "그 등록일부터 3년의 기간 내에 권리행사를 하였는지 여부를 심리하여 위 선정자들의 피고들에 대한 손해배상청구권이 시효로 소멸하였다고 볼 수 있는지를 판단하여야 할 것이다"

**미증명** (court_undetermined): 선정자 1,222, 1,243, 1,882에 관해 대법원은 원심의 등록일 인정(1988. 3. 18., 1972. 6. 1., 1972. 1. 1.)이 명백히 잘못되었다며 등록일과 그로부터 3년 내 권리행사 여부를 다시 심리하라고 파기환송했다(s78~s80). 시효 완성 여부를 결론짓지 않았다. 보훈병원의 검진 결과 통보일(1994. 1. 11.경, 1995. 3. 9.경, 1993년 8월경)은 등록이 그 무렵 이루어졌을 '여지'를 말할 뿐이어서 안 날로 옮기지 않았다.
-/

end I6

end VJK.Civil.TortLimitation.Cases.C2006Da17553
