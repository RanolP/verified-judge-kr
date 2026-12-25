import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2016-02-18 선고 2015두1243 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-02-18_2015두1243.md` (sha256 `182d0e34b37a21e7…`).
문장 대장: `docs/nts47/ledger/2015두1243.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2015Du1243

namespace I2

/-!
## 쟁점 2015두1243-2 — 검증용(사후 검증)

법원의 결론: 위법
[s56] 원문: "부정한 적극적 행위에 해당한다고 할 수 없고"

**미증명** (other): 대법원이 말한 것은 "원고의 행위들이 부정한 적극적 행위에 해당하지 않는다"(s56, 결론 그 자체)와 그 근거인 "거주지 이전 의사가 없었다고 단정하기 어렵다·허위/가장행위가 아니다·다른 은닉의도 행위가 없다"이다. 이것들을 묶어 전제로 받으면 결론을 받는 것과 같고, 비거주자 위장 행위가 부정행위인지 사실에서 가르는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s52] 원문: "종합소득세에 대한 가산세 부과처분" -/
  f1 : w.kind = some .noReturn

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .noReturn }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.PenaltyKind.Cases.C2015Du1243
