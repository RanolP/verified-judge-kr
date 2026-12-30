import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 수원지방법원 안산지원 2015-01-08 선고 2013가합21755 (주주총회결의취소의소)

원문: precedent-kr `민사/하급심/수원지방법원 안산지원_2015-01-08_2013가합21755.md` (sha256 `ac296377d25860ab…`).
문장 대장: `docs/corpnull429/ledger/2013가합21755.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2013GaHap21755

namespace I1

/-!
## 쟁점 2013가합21755-1 — hold-out(사후 검증)

법원의 결론: 경합하는 양수인·압류채권자보다 앞선다
[s56] 원문: "원고들의 주주권은 소외 3, 소외 4의 그것에 우선하게 되고"

**미증명** (no_facts): 경합하는 양수인이 확정일자 있는 통지·승낙을 갖추지 못했다는 사실 인정이 없고 "입증이 없는 이상"이라는 증명의 문제로만 적혀 있어 사실로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s50] 원문: "같은 날 피고 회사에 이 사건 후행 양도에 관하여 확정일자 있는 양도통지를 한 사실이 인정된다" -/
  f1 : w.perfectedOn = some 20120813
  /-- [s55] 원문: "소외 3, 소외 4가 먼저 망인으로부터 피고 회사의 주권발행 전 주식 40,000주를 양도받고" -/
  f2 : w.rivalIsTransferee = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    perfectedOn := some 20120813
    rivalIsTransferee := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013가합21755-2 — hold-out(사후 검증)

법원의 결론: 회사에 대하여 주주권을 행사할 수 있다
[s56] 원문: "피고 회사를 상대로 그러한 주주권을 행사할 수 있는바"

**미증명** (rule_conflict): 법원은 명의개서를 마치지 않은 후행 양수인(원고들)이 확정일자로 우선한다는 이유로 회사에 주주권을 행사해 결의취소의 소를 낼 수 있다고 했다(s56, s76). 규칙(MayExercise)은 명부에 없으면 명의개서 청구가 부당하게 거절·지연된 때에만 행사를 인정한다. 법원은 회사에 명의개서 의무가 있다는 점만 들었고(s56, s74) 원고들이 청구했다가 거절당했다는 인정은 없어, 그런 일이 없었다고 보면 규칙은 반대 결론을 낸다(반대 결론을 정식으로 증명한 것은 아니다). 전원합의체 2015다248342 전의 판결이라 법리가 바뀐 데서 온 차이다. 원고들이 명부에 없다는 점도 회사 주장의 소개와 명의개서를 명한 주문으로만 드러나 인정사실로 옮기지 않았다.
-/

end I2

end VJK.Civil.CorpNullity.Cases.C2013GaHap21755
