import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1997-11-28 선고 96누11495 (지역개발세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-11-28_96누11495.md` (sha256 `65539b55d5e54444…`).
문장 대장: `docs/nts15/ledger/96누11495.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C96Nu11495

namespace I1

/-!
## 쟁점 96누11495-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s19] 원문: "신의성실의 원칙에 관한 법리오해의 위법이 있다고 할 수 없다"

**미증명** (other): [순환-B] 과세관청 아닌 기관의 안내를 과세관청의 견해로 볼지가 다툼이고, 협의가 없었다는 사실에서 그 결론을 내는 일반 법리는 판결문에 없다(원칙적 요건만 있다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "수출입업체에 컨테이너선의 취항사실을 알리면서 울산항을 이용하여 컨테이너를 수출입하는 경우 항만시설이용료가 50% 감면될 뿐만 아니라 지역개발세의 부담도 없다는 취지의 안내공문을 발송한 사실" -/
  f1 : w.reliedActs = [.announcement]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "지역개발세 면제에 관한 과세관청의 견해표명이 있었다거나, 그와 마찬가지로 볼 수는 없다" -/
  a1 : ¬ w.expressesView .announcement

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.announcement] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C96Nu11495
