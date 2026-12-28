import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 1995-05-23 선고 94다36421 (주주권확인)

원문: precedent-kr `민사/대법원/대법원_1995-05-23_94다36421.md` (sha256 `295afbed2844850b…`).
문장 대장: `docs/corpnull429/ledger/94다36421.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C94Da36421

namespace I1

/-!
## 쟁점 94다36421-1 — 검증용(사후 검증)

법원의 결론: 회사에 대한 관계에서 주식 양수인이 주주다
[s12] 원문: "주권발행 전에 주식을 양수한 자는 주주명부상의 명의개서가 없어도 회사에 대하여 자신이 적법하게 주식을 양수한 자로서 주주권자임을 주장할 수 있다"

**미증명** (no_facts): 양도 당시 주권이 발행되지 않았고 회사 성립이나 신주 납입기일 뒤 6월이 지났다는 인정 구절이 없다. 법리 문장(s11)과 일반론(s12)에만 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고와 소외 2 사이의 주식 및 신주인수권의 양도를 승락하였다고 인정" -/
  f1 : w.transferMade = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferMade := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 94다36421-2 — 검증용(사후 검증)

법원의 결론: 경합하는 양수인·압류채권자보다 앞선다
[s19] 원문: "원심이 확정일자 있는 증서에 의하여 피고 회사의 승락을 받은 원고를 적법한 주식 및 신주인수권의 양수인이라고 판단한 것은 정당하다"

**미증명** (no_facts): 원고가 확정일자 있는 승낙을 받은 날짜가 적혀 있지 않고, 피고 1이 확정일자 있는 통지·승낙을 갖추었는지도 적혀 있지 않다. 원고가 확정일자 있는 승낙을 받았다는 사실만으로는 규칙(Prior)이 요구하는 앞뒤를 말할 수 없다.
-/

end I2

end VJK.Civil.CorpNullity.Cases.C94Da36421
