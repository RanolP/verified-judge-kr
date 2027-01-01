import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2011-06-09 선고 2009다52304 (컴퓨터 프로그램 복제등 금지·컴퓨터 프로그램 복제등 금지)

원문: precedent-kr `민사/대법원/대법원_2011-06-09_2009다52304_52311.md` (sha256 `6f516f6d82876a3f…`).
문장 대장: `docs/copyright/ledger/2009다52304.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2009Da52304

namespace I1

/-!
## 쟁점 2009다52304-1 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s17] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: source_translation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이미 존재하는 COBOL 소스코드를 일정하게 정해진 규칙에 따라 사람 혹은 기계를 사용하여 번역한 것으로 판단되었는데" -/
  f1 : w.translatedFromSource
  /-- [s16] 원문: "원고 FNS의 허락 없이" -/
  f2 : ¬ w.holderLicense

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "컴퓨터프로그램(이하 ‘Bancs’라 하고" -/
  a1 : w.workUndisputed
  /-- [s12] 원문: "프로그램저작권자인 원고 티씨에스 파이낸셜 솔루션즈 오스트레일리아 피티와이 엘티디" -/
  a2 : w.holderUndisputed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Infringes w .derivativeWork := by
  exact ⟨.undisputed ha.a1, .undisputed ha.a2, .translatedSource hf.f1, .noLicense hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    translatedFromSource := True
    holderLicense := False
    workUndisputed := True
    holderUndisputed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 2009다52304-3 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s30] 원문: "원심판단은 정당하고"

**미증명** (rule_gap): Bancs 자체의 복제·배포 금지청구다. "개작물을 이용하여 작성했을 뿐 Bancs를 복제하여 작성한 것이 아닌 이상"이 곧 결론이고, 개작물을 이용한 작성이 원프로그램의 복제가 아니라는 일반 법리가 판결문에 없다.
-/

end I3

namespace I4

/-!
## 쟁점 2009다52304-4 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s34] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 배타적발행권 설정 여부는 계약 해석이고, 영업권·채권 침해의 위법성은 여러 사정을 종합하는 불법행위 판단이다. 이를 담는 저작권 규칙이 없다.
-/

end I4

end VJK.Copyright.Ledger.Cases.C2009Da52304
