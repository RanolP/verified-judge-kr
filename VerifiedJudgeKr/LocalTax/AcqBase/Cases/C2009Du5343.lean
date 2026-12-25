import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2009-09-10 선고 2009두5343 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-09-10_2009두5343.md` (sha256 `a152da423e9d1fc8…`).
원심: 대구고등법원 2009-03-20 선고 2008누1413, precedent-kr `세무/하급심/대구고등법원_2009-03-20_2008누1413.md` (sha256 `683bccb76f406438…`).
제1심: 대구지방법원 2008-07-23 선고 2007구합1790, precedent-kr `세무/하급심/대구지방법원_2008-07-23_2007구합1790.md` (sha256 `9bc0bba325c97e02…`).
문장 대장: `docs/acq10/ledger/2009두5343.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2009Du5343

namespace I1

/-!
## 쟁점 2009두5343-1 — 보정용

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s11] 원문: "원심의 위와 같은 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: necessary_prep
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "구 지방세법 시행령(2006. 12. 30. 대통령령 제19817호로 개정되기 전의 것) 제82조의3 제1항" -/
  f2 : w.decreeBefore = some 19817
  /-- [s10] 원문: "이 사건 송전철탑 설치공사" -/
  f3 : w.cause = some .construction
  /-- [제1심 대구지방법원 2008-07-23 선고 2007구합1790 · b14] 원문: "원고가 과세표준에 포함시키지 않은 진입도로 공사비, 삭도장·헬기장 공사비, 훼손지복구비, 대체산림조성비 등을 과세표준에 추가한"
  상급심에서 파기·배척되지 않음: 처분의 경위로 당사자 다툼 없는 사실(b15). 원심이 제1심 이유를 인용했고(a13-a15) 상고는 기각됨(s19) -/
  f4 : w.costInBase = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "당해 과세물건인 송전철탑을 취득하기 위하여 필요ㆍ불가결한 준비행위 또는 그 수반행위에 소요된 것이므로" -/
  a1 : w.necessaryPrep

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CostGrounded w := by
  exact ⟨hf.f4, .prep, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 19817
    cause := some .construction
    necessaryPrep := True
    costInBase := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C2009Du5343
