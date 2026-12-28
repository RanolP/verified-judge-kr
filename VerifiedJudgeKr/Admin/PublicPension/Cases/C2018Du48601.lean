import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2018-11-29 선고 2018두48601 (퇴직급여및퇴직수당제한지급처분취소청구)

원문: precedent-kr `일반행정/대법원/대법원_2018-11-29_2018두48601.md` (sha256 `cd34e07cae767970…`).
문장 대장: `docs/opens65/ledger/2018두48601.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2018Du48601

namespace I1

/-!
## 쟁점 2018두48601-1 — 보정용

법원의 결론: 급여 감액사유에 해당한다
[s50] 원문: "원고의 행위가 이 사건 조항에서 정한 ‘공금의 유용’에 해당한다고 본 원심의 결론은 타당하다"

**미증명** (vocab_gap): 순환: 해임사유인 업무상 배임이 공금의 유용에 해당하는지가 이 사건의 쟁점이고(s11), 규칙은 이를 평가 술어 breachIsMisuse로만 받는다. 법원의 그 평가(s49, s50)를 전제로 받으면 결론을 가정하는 셈이다. 신축공사비를 허위로 늘려 사적인 보수공사비를 지급하게 한 사실(s24, s26, s49)은 있으나 이를 옮길 원자 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "국가공무원인 원고" -/
  f1 : w.scheme = some .civil
  /-- [s29] 원문: "금품 및 향응수수, 공금의 횡령·유용으로 징계 해임된 경우" -/
  f2 : w.reason = some .removal
  /-- [s28] 원문: "2016. 4. 27. 국가공무원법 제56조의 성실의무 위반을 이유로 원고를 해임하는 이 사건 징계처분을 하였다" -/
  f3 : w.removedOn = some 20160427
  /-- [s11] 원문: "공사대금을 허위로 부풀려 사적인 용도로 사용한 행위를 이유로 해임처분을 받았는데" -/
  f4 : w.misconducts = some [.breach]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scheme := some .civil
    reason := some .removal
    removedOn := some 20160427
    misconducts := some [.breach] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2018Du48601
