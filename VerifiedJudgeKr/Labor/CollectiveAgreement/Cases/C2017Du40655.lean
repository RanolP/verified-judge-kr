import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2018-09-13 선고 2017두40655 (교섭대표노동조합공정대표의무위반시정재심신청판정취소)

원문: precedent-kr `일반행정/대법원/대법원_2018-09-13_2017두40655.md` (sha256 `3196678ce203a446…`).
문장 대장: `docs/cba32/ledger/2017두40655.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2017Du40655

namespace I1

/-!
## 쟁점 2017두40655-1 — 검증용(사후 검증)

법원의 결론: 공정대표의무를 위반했다
[s15] 원문: "공정대표의무 위반이라고 판단하였다"

**미증명** (other): 순환: 교섭대표노동조합에만 사무실을 준 데에 합리적 이유가 있는지가 바로 다툰 점이다. 특별한 사정이 없는 한 다른 노동조합에도 사무실을 주어야 하고 물리적 한계나 비용 부담은 이유가 되지 않는다는 법리는, 특별한 사정이 없다는 사실을 말한 구절이 없어 규칙에 넣지 않았다. 그 노동조합이 교섭창구 단일화 절차에 참여했다는 인정 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "교섭대표노동조합에만 노동조합 사무실을 제공하는 것을 내용으로 하여 체결한 단체협약 조항" -/
  f1 : w.treatment = some .office
  /-- [s15] 원문: "교섭대표노동조합에만 노동조합 사무실을 제공하는 것을 내용으로 하여 체결한 단체협약 조항" -/
  f2 : w.differed = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    treatment := some .office
    differed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2017Du40655
