import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2018-10-25 선고 2016다42800_42817_42824_42831 (매매대금반환·매매대금반환·매매대금반환·매매대금반환)

원문: precedent-kr `민사/대법원/대법원_2018-10-25_2016다42800_42817_42824_42831.md` (sha256 `e096bfbef8866c36…`).
문장 대장: `docs/corpnull429/ledger/2016다42800_42817_42824_42831.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2016Da42800_42817_42824_42831

namespace I1

/-!
## 쟁점 2016다42800_42817_42824_42831-1 — 검증용(사후 검증)

법원의 결론: 회사에 대한 관계에서 주식 양수인이 주주가 아니다
[s36] 원문: "주권이 발행되지 않은 이 사건 주식이 피고들로부터 아남인스트루먼트에게 이전되었다고 볼 수 없고"

**미증명** (vocab_gap): 주식이 옮겨 가지 않은 까닭은 매매계약이 구 상법 제341조의 자기주식 취득 금지에 어긋나 무효라는 것이다. 어휘에는 양도 합의의 효력을 말하는 필드가 없고 transferMade는 합의가 있었다는 것만 말한다. HoldsShares도 원인계약이 무효인 경우를 가리지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s36] 원문: "주권이 발행되지 않은 이 사건 주식" -/
  f1 : w.certIssued = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    certIssued := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2016Da42800_42817_42824_42831
