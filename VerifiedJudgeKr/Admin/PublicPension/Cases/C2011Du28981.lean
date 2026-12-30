import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2013-10-31 선고 2011두28981 (퇴직급여제한지급처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2013-10-31_2011두28981.md` (sha256 `7ad38b3c45cf715e…`).
문장 대장: `docs/opens65/ledger/2011두28981.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2011Du28981

namespace I1

/-!
## 쟁점 2011두28981-1 — 검증용(사후 검증)

법원의 결론: 급여 감액사유에 해당하지 않는다
[s13] 원문: "‘금품 및 향응 수수로 인하여 징계 해임된 경우’에 해당하지 아니한다"

**미증명** (other): 순환: 받은 돈이 공무원의 지위를 이용한 것인지, 사적으로 빌린다며 속여 받은 것뿐인지가 다툰 점이다. 규칙의 `private_`를 고르면 그 평가(s12)를 그대로 받는 것이어서 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고는 위 편취행위에 대하여 사기죄로 형사입건된 것을 징계사유로 하여 해임처분을 받은 사실" -/
  f1 : ∃ d, w.removedOn = some d
  /-- [s11] 원문: "차용금 명목으로 500만 원을 교부받아 이를 편취한 사실" -/
  f2 : ∃ l, w.misconducts = some [.received l]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    removedOn := some 20081224
    misconducts := some [.received .private_] }

theorem consistent : Findings model := by
  exact ⟨⟨_, rfl⟩, ⟨_, rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2011Du28981
