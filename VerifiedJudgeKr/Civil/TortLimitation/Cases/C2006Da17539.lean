import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2013-07-12 선고 2006다17539 (손해배상(기)[배트남전 참전군인 고엽제 피해 손해배상청구 사건])

원문: precedent-kr `민사/대법원/대법원_2013-07-12_2006다17539.md` (sha256 `b0f6ba54126342b6…`).
문장 대장: `docs/tort766/ledger/2006다17539.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2006Da17539

namespace I3

/-!
## 쟁점 2006다17539-3 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s77] 원문: "위 규정에 따른 피고들의 소멸시효 항변을 위와 같은 이유로 배척한 조치는 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s77] 원문: "위 가압류신청일(1999. 5. 4.)이나 이 사건 소제기일(1999. 9. 30.)" -/
  f1 : w.claimDate = some 19990504 ∨ w.claimDate = some 19990930
  /-- [s86] 원문: "고엽제 제조회사인 피고들" -/
  f2 : w.debtor = .privateParty
  /-- [s13] 원문: "선정자들은 제2차 베트남전쟁(이하 ‘베트남전’이라 한다) 동안 우리나라 군대의 구성원으로 베트남에 파병되어 복무한 베트남전 참전군인들 또는 그 유족들로서" -/
  f3 : w.creditor = .privateParty
  /-- [s76] 원문: "고엽제후유증환자 등록을 마친 날부터 3년이 경과하기 전에 피고들의 특허권 중 일부에 대하여 가압류를 신청하거나 이 사건 소를 제기한 선정자들" -/
  f4 : ∃ r, w.registeredOn = some r ∧ ∀ c, w.claimDate = some c → c ≤ addYears r 3

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s76] 원문: "고엽제후유증환자 판정을 받고 그에 관한 등록을 마칠 무렵 고엽제 노출과 보유 질병 사이의 인과관계에 관하여 적절한 근거를 가지게 됨으로써 현실적이고 구체적으로 인식하게 되었다고 봄이 상당하므로" -/
  a1 : ∀ r k, w.registeredOn = some r → w.knewOn k → r ≤ k

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ShortLapsed w := by
  intro ⟨c, hc, _, k, hk, hlt⟩
  obtain ⟨r, hr, hw⟩ := hf.f4
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt (le_addYears_of_le (ha.a1 r k hr hk) (hw c hc)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19990504
    registeredOn := some 19970101
    knewOn := fun d => d = 19970101 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨Or.inl rfl, rfl, rfl, ⟨19970101, rfl, ?_⟩⟩, ⟨?_⟩⟩
  · intro c hc
    have h : c = 19990504 := (Option.some.inj hc).symm
    subst h
    decide
  · intro r k hr hk
    have h : r = 19970101 := (Option.some.inj hr).symm
    have h2 : k = 19970101 := hk
    subst h h2
    exact Nat.le_refl _

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2006다17539-4 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s90] 원문: "위 나머지 선정자들에 대한 피고들의 소멸시효 항변을 배척한 결론은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s77] 원문: "위 가압류신청일(1999. 5. 4.)이나 이 사건 소제기일(1999. 9. 30.)" -/
  f1 : w.claimDate = some 19990504 ∨ w.claimDate = some 19990930
  /-- [s77] 원문: "고엽제후유증환자 등록일부터 위 가압류신청일(1999. 5. 4.)이나 이 사건 소제기일(1999. 9. 30.)까지 민법 제766조 제1항에서 정한 3년의 소멸시효기간이 경과한 선정자들을 제외한 나머지 선정자들" -/
  f2 : ∃ r, w.registeredOn = some r ∧ ∀ c, w.claimDate = some c → c ≤ addYears r 3

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s87] 원문: "장기소멸시효기간 경과 선정자들이 고엽제후유증환자로 등록하여 자신의 피부 질환이 염소성여드름에 해당하고 그것이 피고들이 제조·판매한 고엽제에 노출된 것과 관련이 있다는 점을 알게 됨으로써 피고들에 대한 손해배상청구권의 존재에 관하여 인식할 수 있게 되기까지는 이들에게 객관적으로 피고들을 상대로 고엽제 피해와 관련한 손해배상청구권을 행사할 것을 기대하기 어려운 장애사유가 있었다고 봄이 상당하다" -/
  a1 : ∀ r, w.registeredOn = some r → w.barLiftedOn r
  /-- [s89] 원문: "위 나머지 선정자들 개개인이 고엽제후유증환자 등록 후 민법상 시효정지의 경우에 준하는 단기간 내에 피고들을 상대로 가압류신청을 하거나 소제기를 하는 등 권리행사를 하는 데에는 상당한 어려움이 있었던 점 등 매우 특수한 사정이 있었고" -/
  a2 : w.specialDelay

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DefenseBarred w := by
  obtain ⟨r, hr, hw⟩ := hf.f2
  rcases hf.f1 with hc | hc
  · exact Or.inr (Or.inr ⟨r, _, Or.inl (ha.a1 r hr), hc, .special ha.a2 (hw _ hc)⟩)
  · exact Or.inr (Or.inr ⟨r, _, Or.inl (ha.a1 r hr), hc, .special ha.a2 (hw _ hc)⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19990504
    registeredOn := some 19970101
    barLiftedOn := fun d => d = 19970101
    specialDelay := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨Or.inl rfl, ⟨19970101, rfl, ?_⟩⟩, ⟨fun r hr => (Option.some.inj hr).symm, True.intro⟩⟩
  intro c hc
  have h : c = 19990504 := (Option.some.inj hc).symm
  subst h
  decide

#assert_no_extra_axioms consistent

end I4

namespace I5

/-!
## 쟁점 2006다17539-5 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s93] 원문: "이들에 대한 피고들의 소멸시효 항변은 권리남용에 해당한다고 할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s77] 원문: "위 가압류신청일(1999. 5. 4.)이나 이 사건 소제기일(1999. 9. 30.)" -/
  f1 : w.claimDate = some 19990504 ∨ w.claimDate = some 19990930
  /-- [s92] 원문: "위 선정자들은 모두 고엽제후유증환자로 등록한 날부터 3년이 경과한 후에 피고들의 특허권 중 일부에 대한 가압류를 신청하거나 그러한 가압류 신청 없이 이 사건 소를 제기하였고" -/
  f2 : ∃ r, w.registeredOn = some r ∧ ∀ c, w.claimDate = some c → addYears r 3 < c

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s93] 원문: "고엽제후유증환자로 등록함으로써 피고들에 대한 손해배상청구권의 존재를 인식하였고 그 손해배상청구권의 행사도 가능하게 되었다고 할 것이어서 객관적으로 권리행사를 기대하기 어려운 장애사유도 소멸하였다고 할 것인데" -/
  a1 : ∀ r, w.registeredOn = some r → w.barLiftedOn r

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : LateAfterRelief w := by
  obtain ⟨r, hr, h⟩ := hf.f2
  rcases hf.f1 with hc | hc
  · exact ⟨r, _, Or.inl (ha.a1 r hr), hc, h _ hc⟩
  · exact ⟨r, _, Or.inl (ha.a1 r hr), hc, h _ hc⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19990504
    registeredOn := some 19950101
    barLiftedOn := fun d => d = 19950101 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨Or.inl rfl, ⟨19950101, rfl, ?_⟩⟩, ⟨fun r hr => (Option.some.inj hr).symm⟩⟩
  intro c hc
  have h : c = 19990504 := (Option.some.inj hc).symm
  subst h
  decide

#assert_no_extra_axioms consistent

end I5

end VJK.Civil.TortLimitation.Cases.C2006Da17539
