import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 서울지방법원 2003-09-03 선고 2003나3033 (임금)

원문: precedent-kr `민사/하급심/서울지방법원_2003-09-03_2003나3033.md` (sha256 `a404bcb0d3a21e59…`).
문장 대장: `docs/cba32/ledger/2003나3033.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2003Na3033

namespace I1

/-!
## 쟁점 2003나3033-1 — 검증용(사후 검증)

법원의 결론: 단체협약의 방식과 체결권한 요건을 갖췄다
[s21] 원문: "그와 반대되는 내용의 기존 단체협약의 적용을 배제하는 내용의 새로운 단체협약이 성립되었다고 할 것이고"

**미증명** (no_facts): 노사공동결의와 동의서에 노동조합과 회사가 서명·날인했는지, 누가 했는지를 말하는 구절이 없다(unionSign, employerSign, unionSigner, employerSigner). s17의 서명은 근로자들이 각 지점·부서별 결의 서면에 한 것이라 협약 당사자의 서명이 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "회사측 자구계획에 대한 동의서를 제출하였다" -/
  f1 : w.written = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    written := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2003나3033-2 — 검증용(사후 검증)

법원의 결론: 단체협약이 비조합원에게도 적용된다(일반적 구속력)
[s21] 원문: "위 단체협약 변경의 효력은 노동조합및노동관계조정법 제35조의 규정에 따라"

**미증명** (rule_gap): 노동조합 가입자는 총 근로자의 과반수에 미달했고(s12), 법원은 약 80%의 근로자가 개별적으로 결의·서명해 동의함으로써 단체협약의 적용을 받게 되었다고 보아 반수 요건을 채웠다. 개별 동의로 적용받는 근로자를 셈한다는 법리가 규칙에 없다(covered는 본래의 적용대상인 근로자 수다). 이 점이 바로 다툰 쟁점이라 halfFound를 사실로 받으면 순환이다. 사실은 "약 80%"라는 비율뿐이어서 수(sameKindTotal, covered)로 옮길 수 없고, 원고들이 동종의 근로자(eligible, scopeAll)라는 구절도 없다.
-/

end I2

end VJK.Labor.CollectiveAgreement.Cases.C2003Na3033
