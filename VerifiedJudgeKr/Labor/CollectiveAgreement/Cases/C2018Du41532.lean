import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2018-11-29 선고 2018두41532 (단체협약의해석에대한견해제시재심판정취소청구의소)

원문: precedent-kr `일반행정/대법원/대법원_2018-11-29_2018두41532.md` (sha256 `c8afa4acf25e40e1…`).
문장 대장: `docs/cba32/ledger/2018두41532.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2018Du41532

namespace I1

/-!
## 쟁점 2018두41532-1 — 보정용

법원의 결론: 실효된 뒤에는 그 조항이 규율하지 않는다
[s34] 원문: "단체협약 중 대학학자보조금 삭감 합의의 효력이 소멸하였다고 판단하였다"

**미증명** (rule_gap): 법원은 노사가 정한 조건이 성취되어 그 조항에 따른 합의 자체가 효력을 잃는다고 했을 뿐(s33), 단체협약이 실효되었다고 인정하지 않았다. 규칙 NotPersists는 조건·기한이 찬 경우에도 단체협약의 실효(AfterLapse)를 따로 요구하므로, 조건 성취만으로 조항이 효력을 잃는 이 판결의 법리를 담지 못한다. 실효를 말하는 문장이 없어 lapseUndisputed도 쓰지 않았다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s34] 원문: "원고가 회생절차 종결을 통해 워크아웃을 졸업함으로써" -/
  a1 : w.after = some .expiredByTerms

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    after := some .expiredByTerms }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2018Du41532
