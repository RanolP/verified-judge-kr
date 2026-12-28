import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 1985-11-12 선고 84다카2344 (손해배상)

원문: precedent-kr `민사/대법원/대법원_1985-11-12_84다카2344.md` (sha256 `3ab78c5db6ce9718…`).
문장 대장: `docs/sale573/ledger/84다카2344.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C84DaKa2344

namespace I1

/-!
## 쟁점 84다카2344-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s18] 원문: "이와 견해를 같이한 원심판결은 정당하고 논지주장과 같이 출소기간에 관한 법리를 오해한 위법이 없으니"

**미증명** (no_facts): 하자를 안 날, 재판 외에서 권리를 행사한 날, 소를 제기한 날이 모두 없다. s10은 인도받은 뒤 측량하여 비로소 알았다고만 하고 날을 적지 않았다. 법원은 제582조의 기간이 출소기간이 아니라는 법리만 판시했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "원고와 피고가 이 사건 대지 전부를 공장부지로서 매매하였는데 그중 일부인 1,727.85평이 제방 및 하천으로 되어 있어 공장부지로 사용할 수 없게된" -/
  f1 : w.basis = some .saleDefect

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .saleDefect }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C84DaKa2344
