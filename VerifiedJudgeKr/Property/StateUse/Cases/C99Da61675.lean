import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2000-02-11 선고 99다61675 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2000-02-11_99다61675.md` (sha256 `52a9642d36b5f0b6…`).
문장 대장: `docs/stateprop72/ledger/99다61675.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C99Da61675

namespace I1

/-!
## 쟁점 99다61675-1 — 검증용(사후 검증)

법원의 결론: 사법상 행위여서 행정처분이 아니다
[s20] 원문: "피고의 대부료 납부고지 역시 사법상의 이행청구에 해당한다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: rent_notice_private
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "국유잡종재산인 이 사건 각 부동산에 대한 대부료의 납부고지" -/
  f1 : w.act = some .rentNotice

theorem holding (w : World) (hf : Findings w) : PrivateAct w := by
  exact Or.inr hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .rentNotice }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C99Da61675
