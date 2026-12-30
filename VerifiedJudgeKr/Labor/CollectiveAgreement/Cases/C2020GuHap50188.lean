import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 서울행정법원 2020-08-13 선고 2020구합50188 (교섭단위분리결정재심판정취소청구의소)

원문: precedent-kr `일반행정/하급심/서울행정법원_2020-08-13_2020구합50188.md` (sha256 `ba8d39497549d952…`).
문장 대장: `docs/cba32/ledger/2020구합50188.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2020GuHap50188

namespace I1

/-!
## 쟁점 2020구합50188-1 — 검증용(사후 검증)

법원의 결론: 교섭단위를 분리할 필요가 없다
[s107] 원문: "콜센터 공무직 상담사를 일반직 및 기타 공무직과 별도의 교섭단위로 분리할 필요성이 인정되지 않는다"

**미증명** (rule_gap): 교섭단위를 분리할 필요가 있는지(제29조의3 제2항)는 근로조건의 차이·고용형태·교섭 관행을 종합한 평가이고 규칙으로 옮겨져 있지 않다(goals가 비어 있다). 어휘로 옮기지 못한 사실: 직군별 임금·근무형태·승진·채용의 비교(s53, s57, s59, s60), 같은 관리세칙과 공통 규정의 적용(s117), 교섭단위가 분리·운영된 사실이 없음(s30, s126), 공무직 임금교섭권한의 재위임(s49).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "원고 노동조합의 총 6개 노동조합이 존재한다" -/
  f1 : w.unions = some 6
  /-- [s48] 원문: "원고를 비롯한 참가인의 교섭단위 내 6개 노동조합은 위 교섭창구 단일화 절차에 참여하였고" -/
  f2 : w.participated = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    unions := some 6
    participated := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2020GuHap50188
