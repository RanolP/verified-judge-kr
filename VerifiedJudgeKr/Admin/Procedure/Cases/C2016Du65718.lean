import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2019-01-31 선고 2016두65718 (가격조정명령취소)

원문: precedent-kr `일반행정/대법원/대법원_2019-01-31_2016두65718.md` (sha256 `69978a95e6ab5fd3…`).
문장 대장: `docs/admproc21/ledger/2016두65718.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2016Du65718

namespace I1

/-!
## 쟁점 2016두65718-1 — hold-out(사후 검증)

법원의 결론: 이유 제시(제23조) 절차를 어기지 않았다
[s42] 원문: "이 사건 조항 제3호 사유를 처분사유로 한 경우에는 이유제시의무 위반이 있다고 보기 어렵지만"

**미증명** (other): 순환: 남은 요건은 원고들이 처분의 근거와 이유를 충분히 알 수 있었다는 평가(knowable)인데, 바로 그것이 이 판결에서 다툰 점에 대한 법원의 결론이다(s44). 처분서에 예상·실제 발행부수를 적었다는 구절은 없다. 알 수 있었다면 위법이 아니라는 데까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "원고들에게 이 사건 각 교과용 도서의 가격 조정을 명하는" -/
  f1 : w.act = .command
  /-- [s31] 원문: "원고들에게" -/
  f2 : w.person = .addressee
  /-- [s31] 원문: "교과용 도서의 가격 조정을 명하는" -/
  f3 : w.subject = .general
  /-- [s31] 원문: "피고 교육부장관은 2014. 3. 27., 나머지 피고들은 2014. 4. 21.부터 2014. 4. 30.까지" -/
  f4 : 20140327 ≤ w.dispDate
  /-- [s43] 원문: "처분서에서 처분사유로 이 사건 조항 제1호나 제3호" -/
  f5 : w.docLaw = true
  /-- [s44] 원문: "처분 전 1차, 2차, 3차 심의회, 설명회 등을 통하여 기준부수 결정방식 등 조정가격 산정방식과 내역에 관한 자료를 제공하여" -/
  f6 : w.toldBefore = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.knowable → ReasonOk w := by
  intro h
  exact Or.inr ⟨Or.inl hf.f5, h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := 20140327
    docLaw := true
    toldBefore := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016두65718-2 — hold-out(사후 검증)

법원의 결론: 이유 제시(제23조) 절차를 어겼다
[s42] 원문: "나머지 사유를 처분사유로 한 경우에는 이유제시의무를 위반한 것으로 볼 수 있다"

**미증명** (other): 순환: 처분서에 원인 사실이 없으므로 남은 것은 원고들이 이유를 충분히 알 수 없었다는 평가(¬ knowable)인데, 이것이 이 판결에서 다툰 점에 대한 결론이다. 면제 사유가 없었다는 구절도 없다. 처분서 기재만으로는 이유 제시가 채워지지 않는다는 데까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "원고들에게 이 사건 각 교과용 도서의 가격 조정을 명하는" -/
  f1 : w.act = .command
  /-- [s31] 원문: "원고들에게" -/
  f2 : w.person = .addressee
  /-- [s31] 원문: "교과용 도서의 가격 조정을 명하는" -/
  f3 : w.subject = .general
  /-- [s31] 원문: "피고 교육부장관은 2014. 3. 27., 나머지 피고들은 2014. 4. 21.부터 2014. 4. 30.까지" -/
  f4 : 20140327 ≤ w.dispDate
  /-- [s43] 원문: "처분서에서 처분사유로 이 사건 조항 제1호나 제3호" -/
  f5 : w.docLaw = true
  /-- [s48] 원문: "해당 각 처분서에는 위와 같은 내용에 관하여 아무런 기재도 없다" -/
  f6 : w.docFacts = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ReasonOk w → w.knowable := by
  intro h
  rcases h with ⟨_, h⟩ | ⟨_, h⟩
  · simp [hf.f6] at h
  · exact h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := 20140327
    docLaw := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2016두65718-3 — hold-out(사후 검증)

법원의 결론: 이유 제시(제23조) 절차를 어겼다
[s49] 원문: "이 사건 조항이나 이 사건 고시를 처분사유로 한 경우에는, 처분의 정확한 근거 법령이 제시되었다고 보기 어렵다"

**미증명** (other): 순환: 이 사건 조항(각 호를 특정하지 않음)이나 고시만 적은 것이 근거 조항의 기재로 모자란다는 것(docLaw = false)이 바로 이 판결의 결론이다(s49). 규칙은 호까지 특정해야 하는지를 정하지 않는다. 처분서의 사실 기재와 알 수 있었는지에 관한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "원고들에게 이 사건 각 교과용 도서의 가격 조정을 명하는" -/
  f1 : w.act = .command
  /-- [s31] 원문: "원고들에게" -/
  f2 : w.person = .addressee
  /-- [s31] 원문: "교과용 도서의 가격 조정을 명하는" -/
  f3 : w.subject = .general
  /-- [s31] 원문: "피고 교육부장관은 2014. 3. 27., 나머지 피고들은 2014. 4. 21.부터 2014. 4. 30.까지" -/
  f4 : 20140327 ≤ w.dispDate

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := 20140327 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Admin.Procedure.Cases.C2016Du65718
