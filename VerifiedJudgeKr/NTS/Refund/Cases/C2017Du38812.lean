import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2017-08-23 선고 2017두38812 (경정청구각하처분취소의소)

원문: precedent-kr `세무/대법원/대법원_2017-08-23_2017두38812.md` (sha256 `40ab7587394d0564…`).
문장 대장: `docs/nts45/ledger/2017두38812.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2017Du38812

namespace I1

/-!
## 쟁점 2017두38812-1 — 검증용(사후 검증)

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s16] 원문: "이 사건 후발적 경정청구는 그 사유가 발생한 것을 안 날부터 2개월의 기간이 경과한 후에 제기된 것이 명백하여 부적법하므로"

이 판결이 스스로 세운 법리로 증명함: forfeiture, known_date
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고가 배임수재 범죄로 얻은 소득에 대하여 추징금을 납부하였다는 사정" -/
  f1 : w.event = .forfeiture
  /-- [s11] 원문: "2014. 8. 26. 추징금을 납부하였다" -/
  f2 : w.eventDate = some 20140826
  /-- [s15] 원문: "원고는 2015. 8. 19. 피고에게" -/
  f3 : w.claimDate = some 20150819
  /-- [s12] 원문: "2015. 3. 16.경 원고에게 2007년 귀속 종합소득세를 결정·고지하는 이 사건 부과처분을 하였다" -/
  f4 : w.determined = true
  /-- [s12] 원문: "2007년 귀속 종합소득세" -/
  f5 : w.taxYear = some 2007

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "그 사유가 발생한 것을 안 날부터 2개월의 기간이 경과한 후에 제기된 것이 명백하여" -/
  a1 : ¬ SubsequentTimely w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ SubsequentOk w := by
  have _ := hf.f1
  exact not_subsequent_of_not_timely w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .forfeiture
    eventDate := some 20140826
    claimDate := some 20150819
    determined := true
    taxYear := some 2007 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨?_⟩⟩
  intro ⟨c, hc, h⟩
  have hc' : c = 20150819 := (Option.some.inj hc).symm
  subst hc'
  rcases h with ⟨k, hk, _⟩ | ⟨e, he, hl⟩
  · cases hk
  · have he' : e = 20140826 := (Option.some.inj he).symm
    subst he'
    revert hl
    decide

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두38812-2 — 검증용(사후 검증)

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s17] 원문: "이러한 원심의 판단에는 후발적 경정청구기간에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다"

**미증명** (rule_gap): 이 쟁점은 '판례가 변경되었음을 안 날'을 기산점으로 삼을 수 없다는 법리(s9)다. 규칙은 이 법리를 knownDate 필드의 뜻(사유가 발생한 사실을 안 날)으로만 담고 있고, 판례 변경일을 기산점으로 한 계산을 배척하는 명제가 없다. 원고가 든 사유는 추징금 납부이고 법령 해석 변경 자체를 사유로 든 청구가 아니어서 event를 해석 변경으로 옮길 구절도 없다. 추징금 납부가 사유에 해당한다는 점과, 청구일(2015. 8. 19.)이 납부일(2014. 8. 26.)부터 센 2개월의 말일보다 뒤라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고가 배임수재 범죄로 얻은 소득에 대하여 추징금을 납부하였다는 사정" -/
  f1 : w.event = .forfeiture
  /-- [s11] 원문: "2014. 8. 26. 추징금을 납부하였다" -/
  f2 : w.eventDate = some 20140826
  /-- [s15] 원문: "원고는 2015. 8. 19. 피고에게" -/
  f3 : w.claimDate = some 20150819
  /-- [s12] 원문: "2015. 3. 16.경 원고에게 2007년 귀속 종합소득세를 결정·고지하는 이 사건 부과처분을 하였다" -/
  f4 : w.determined = true
  /-- [s12] 원문: "2007년 귀속 종합소득세" -/
  f5 : w.taxYear = some 2007

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Ground w ∧ subsequentLimit 20140826 < 20150819 := by
  refine ⟨?_, by decide⟩
  simp only [Ground, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .forfeiture
    eventDate := some 20140826
    claimDate := some 20150819
    determined := true
    taxYear := some 2007 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Refund.Cases.C2017Du38812
