import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2021-07-08 선고 2017두69977 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2021-07-08_2017두69977.md` (sha256 `b2b2ce62f944f273…`).
문장 대장: `docs/nts47/ledger/2017두69977.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2017Du69977

namespace I3

/-!
## 쟁점 2017두69977-3 — 검증용(사후 검증)

법원의 결론: 위법
[s31] 원문: "증여세 부과처분 중 부당무신고가산세 부분은 위법하다"

**미증명** (other): 대법원의 판단(s31)은 ① 매매 외관 형성은 통상의 부수행위 ② 수탁자가 포탈 목적의 적극적 행위를 했다고 보기 어려움 ③ 부과·징수를 곤란하게 하는 적극적 행위의 사정이 없음이다. ②③은 부정행위의 정의 그대로라 전제로 받으면 결론을 받는 것과 같고, ①에서 나머지를 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "증여세(부당무신고가산세 포함)를 부과하였다" -/
  f1 : w.kind = some .noReturn
  /-- [s31] 원문: "원고 1이 진미선개발 주식을 원고 2, 원고 3, 원고 4, 원고 5, 원고 6, 원고 7에게 명의신탁하면서" -/
  f2 : w.nomineeUse = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .noReturn
    nomineeUse := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.PenaltyKind.Cases.C2017Du69977
