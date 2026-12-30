import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2024-01-04 선고 2021도5723 (마약류관리에관한법률위반(향정)·마약류관리에관한법률위반(대마))

원문: precedent-kr `형사/대법원/대법원_2024-01-04_2021도5723.md` (sha256 `3a72463dc1ee4f2f…`).
문장 대장: `docs/confisc48/ledger/2021도5723.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2021Do5723

namespace I1

/-!
## 쟁점 2021도5723-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "법리를 오해하여 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 심리를 다하지 않았다는 이유의 파기환송이다. 실질적으로 기여했다고 단정하기 어렵고(s9) 비례의 원칙상 몰수가 제한된다고 볼 여지가 많다고(s10) 했을 뿐, 몰수할 수 없다고 단정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "구 형법 제48조 제1항 제1호의 ‘범죄행위에 제공한 물건’에 해당된다고 보아 몰수를 명한 제1심판결을 유지하였는바" -/
  f1 : w.basis = .code48
  /-- [s9] 원문: "이 사건 휴대전화(증 제3호)" -/
  f2 : w.asset = some .tangible

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .tangible }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2021Do5723
