import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 서울중앙지방법원 2014-07-24 선고 2014라60 (가압류취소)

원문: precedent-kr `민사/하급심/서울중앙지방법원_2014-07-24_2014라60.md` (sha256 `6ef83c00e8d3369f…`).
문장 대장: `docs/prov288/ledger/2014라60.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2014Ra60

namespace I1

/-!
## 쟁점 2014라60-1 — 검증용(사후 검증)

법원의 결론: 신청할 자격이 있다
[s28] 원문: "신청인 역시 이해관계인에 해당한다고 봄이 상당하다"

**미증명** (rule_gap): 법원은 가압류 목적물 양수인에 대한 채권자가 제288조 제1항 제3호의 이해관계인에 해당한다고 했다(s28). 규칙에는 어떤 사람이 이해관계인인지 정하는 법리가 없어 w.interested로만 받는데, 그 점이 바로 다툼이므로 전제로 받으면 순환이다. 신청인이 양수인을 대위하여 신청했다고 말한 구절은 없어 subrogee로 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "신청인은 2012. 2. 7. 신청외 1, 4, 5, 6, 7(이하 ‘신청외 1 등’이라고 한다)에 대한 국세 채권으로 이 사건 부동산 중 신청외 1 등의 각 지분에 관하여 압류 등기를 마쳤다" -/
  f1 : w.applicant = some .outsider
  /-- [s20] 원문: "이 사건 가압류 결정의 취소를 구하는 신청을 하였는데" -/
  f2 : w.remedy = some .cancel
  /-- [s20] 원문: "이 사건 가압류가 집행된 후 3년간 본안 소송을 제기하지 아니하였음을 이유로" -/
  f3 : w.ground = some .noSuit

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Standing w ↔ w.interested := by
  simp [Standing, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applicant := some .outsider
    remedy := some .cancel
    ground := some .noSuit }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014라60-2 — 검증용(사후 검증)

법원의 결론: 신청인이 든 취소사유가 있다
[s32] 원문: "민사집행법 제288조 제1항 제3호에 따라 취소되어야 한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "이 사건 가압류가 집행된 후 3년간 본안 소송을 제기하지 아니하였음을 이유로" -/
  f1 : w.ground = some .noSuit
  /-- [s12] 원문: "2005. 10. 25. 이 사건 부동산에 관하여 가압류 기입등기가 마쳐졌다" -/
  f2 : w.start = some (.executed 20051025)
  /-- [s19] 원문: "피신청인은 2009. 8. 12. 신청외 2를 상대로 서울중앙지방법원 2009가합91434호로 이 사건 가압류의 본안 소송을 제기하여" -/
  f3 : w.action = some (.suit 20090812)
  /-- [s12] 원문: "위 법원은 2005. 10. 24. 가압류 결정(이하 ‘이 사건 가압류 결정’이라고 한다)을 하였으며" -/
  f4 : w.form = some .decision

theorem holding (w : World) (hf : Findings w) : CancelGround w := by
  simp only [CancelGround, hf.f1]
  refine ⟨20051025, ?_, Or.inl (by decide), ?_⟩
  · simp [StartsOn, hf.f2]
  · simp only [hf.f3]
    rw [suitYears_three w (by decide) hf.f4]
    decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .noSuit
    start := some (.executed 20051025)
    action := some (.suit 20090812)
    form := some .decision }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ProvisionalCancel.Cases.C2014Ra60
