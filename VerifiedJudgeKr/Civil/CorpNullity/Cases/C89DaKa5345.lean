import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 1989-07-11 선고 89다카5345 (임시주주총회,이사회결의무효확인)

원문: precedent-kr `민사/대법원/대법원_1989-07-11_89다카5345.md` (sha256 `a432f64e506e542a…`).
문장 대장: `docs/corpnull429/ledger/89다카5345.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C89DaKa5345

namespace I1

/-!
## 쟁점 89다카5345-1 — 검증용(사후 검증)

법원의 결론: 회사에 대하여 주주권을 행사할 수 없다
[s13] 원문: "일부의 주식을 소유한 주주에 지나지 않는 위 이석재 1인만이 참석하여 개최한"

**미증명** (vocab_gap): 명부에 이름은 올라 있으나 그 기재가 실체 없이 만들어졌다는 사실을 옮길 필드가 없다. 이 사람은 앞선 양수인의 인장을 써서 명의개서청구서와 양도증서를 만들고 주주명의를 자기 앞으로 옮겼다(s7). onRegister는 적법한 명부에 적힌 경우만 말하므로 참으로 적을 수 없고, 적히지 않았다는 뜻의 거짓으로 적을 수도 없다.
-/

end I1

namespace I2

/-!
## 쟁점 89다카5345-2 — 검증용(사후 검증)

법원의 결론: 회사에 대한 관계에서 주식 양수인이 주주다
[s13] 원문: "피고 회사에 대한 관계에서는 48,000주의 주식에 관하여는 위 이원환이"

**미증명** (no_facts): 주권을 인도받았다는 인정은 50,000주 가운데 37,000주뿐이다(s7). 48,000주 전부에 관하여는 배서와 명의개서를 받았다고만 되어 있어, 나머지 주식의 주권 교부(delivered)를 전제로 적을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "피고 회사의 전주식 50,000주를 소외 이원환에게 대금 600,000,000원에 양도하기로 하는 주식양도계약을 체결하여" -/
  f1 : w.transferMade = some true
  /-- [s7] 원문: "48,000주에 관하여는 주권을 그 앞으로 배서받음과 동시에" -/
  f2 : w.certIssued = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferMade := some true
    certIssued := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C89DaKa5345
