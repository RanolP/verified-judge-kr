import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 의정부지방법원 2011-05-27 선고 2009가합5541 (명의개서절차이행등)

원문: precedent-kr `민사/하급심/의정부지방법원_2011-05-27_2009가합5541.md` (sha256 `b8f387718c67e358…`).
문장 대장: `docs/corpnull429/ledger/2009가합5541.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2009GaHap5541

namespace I1

/-!
## 쟁점 2009가합5541-1 — hold-out(사후 검증)

법원의 결론: 회사에 대한 관계에서 주식 양수인이 주주가 아니다
[s51] 원문: "피고 콤텍시스템은 위 재발행된 주권을 유효하게 취득하지 못함에 따라 이 사건 주식을 행사할 수 없고"

**미증명** (vocab_gap): 양수인은 제권판결로 재발행된 주권을 교부받았는데 그 뒤 제권판결이 취소되어 재발행 주권이 효력을 잃었다. World에는 교부받은 주권이 효력 있는 주권인지를 말하는 필드가 없다. 원래의 주권을 교부받지 않았다고 직접 말하는 문장도 없어 delivered = some false를 적을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "이 사건 주식을 대금 5억 9,000만 원에 양도" -/
  f1 : w.transferMade = some true
  /-- [s14] 원문: "이 사건 주권을 교부하였다" -/
  f2 : w.certIssued = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferMade := some true
    certIssued := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2009GaHap5541
