import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2008-07-10 선고 2008도2422 (정보통신망이용촉진및정보보호등에관한법률위반(명예훼손))

원문: precedent-kr `형사/대법원/대법원_2008-07-10_2008도2422.md` (sha256 `6f22194907684aa0…`).
문장 대장: `docs/defamation/ledger/2008도2422.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2008Do2422

namespace I1

/-!
## 쟁점 2008도2422-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s16] 원문: "이와 같은 취지의 원심 판단은 정당하고"

**미증명** (no_facts): 구 제61조 제2항의 유죄에 필요한 허위임의 인식(knewFalse)을 인정하는 구절이 판결문에 없다('진위를 확인하지 않았다'는 인식이 아니다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "인터넷 포탈사이트의 피해자에 대한 기사란에" -/
  f1 : w.medium = some .internet
  /-- [s13] 원문: "불특정 다수의 이용자들이 쉽게 그 내용을 확인할 수 있는 것" -/
  f2 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "허위 사실의 존재를 구체적으로 암시하는 방법으로 사실을 적시한 경우에 해당" -/
  a1 : w.factStated
  /-- [s16] 원문: "피고인에게 비방의 목적이나 명예훼손의 고의가 없었다고 할 수는 없다" -/
  a2 : w.slanderPurpose
  /-- [s16] 원문: "피고인에게 비방의 목적이나 명예훼손의 고의가 없었다고 할 수는 없다" -/
  a3 : w.intent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    medium := some .internet
    reach := some .public
    factStated := True
    slanderPurpose := True
    intent := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2008Do2422
