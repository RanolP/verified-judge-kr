import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 1991-09-24 선고 90후2119 (권리범위확인)

원문: precedent-kr `특허/대법원/대법원_1991-09-24_90후2119.md` (sha256 `c20f4ef9b20c5075…`).
문장 대장: `docs/design33/ledger/90후2119.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C90Hu2119

namespace I1

/-!
## 쟁점 90후2119-1 — hold-out(사후 검증)

법원의 결론: 확인대상디자인이 등록디자인의 권리범위에 속하지 않는다
[s8] 원문: "심판청구인이 제조판매하였다는 (가)호 의장은 그 원통체의 날개편이 직선이라 하더라도 이사건 등록의장의 권리범위에 속한다고 할 수는 없게 된다고 할 것이다"

**미증명** (vocab_gap): 순환: 피심판청구인들이 다툰 등록의장과 인용의장의 유사(w.similar)를 법원 판단(s8, s9)에서 그대로 받아야만 선다. 출원일과 공개 장소도 적혀 있지 않고, '이보다 먼저 등록되어 공지된'(s8)이 출원 전이라는 뜻인지도 분명하지 않아 부분 증명도 두지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "먼저 등록되어 공지된" -/
  f1 : w.channel = some .known
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.graceInvoked = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    channel := some .known }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C90Hu2119
