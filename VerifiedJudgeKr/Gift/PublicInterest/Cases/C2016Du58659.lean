import VerifiedJudgeKr.Gift.PublicInterest.Rules

/-!
# 대법원 2021-06-24 선고 2016두58659 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2021-06-24_2016두58659.md` (sha256 `ad93e38c40ed8108…`).
문장 대장: `docs/gift48/ledger/2016두58659.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.PublicInterest.Cases.C2016Du58659

namespace I1

/-!
## 쟁점 2016두58659-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s22] 원문: "이와 다른 전제에서 이루어진 이 사건 처분은 위법"

**미증명** (no_facts): 출연자가 내국법인과 특수관계가 없어 다른 공익법인 보유분을 합하지 않는다는 판단이다. 위법까지 가려면 원고가 이미 보유한 주식이 없다는 사실이 필요한데 판결문이 말하지 않는다. ‘합산하지 않는다’만 증명하면 특수관계 부정 전제를 그대로 옮기는 것이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "발행주식 총수의 약 9.92%" -/
  f1 : w.receivedBp = some 992

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    receivedBp := some 992 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.PublicInterest.Cases.C2016Du58659
