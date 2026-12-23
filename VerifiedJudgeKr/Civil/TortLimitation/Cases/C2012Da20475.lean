import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2012-07-12 선고 2012다20475 (대여금등)

원문: precedent-kr `민사/대법원/대법원_2012-07-12_2012다20475.md` (sha256 `00c92540f89ef79b…`).
문장 대장: `docs/tort766/ledger/2012다20475.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2012Da20475

namespace I1

/-!
## 쟁점 2012다20475-1 — 보정용

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s19] 원문: "소외 4 등 원고 회사의 이익을 정당하게 보전할 권한을 가진 다른 임원 또는 사원이나 직원 등이 손해배상청구권을 행사할 수 있을 정도로 망인의 불법행위를 안 때를 소멸시효의 기산점으로 잡아 소멸시효의 완성 여부를 판단해야 할 것이다"

**미증명** (court_undetermined): 대법원은 감사(소외 3)가 대표이사와 공동불법행위를 했으므로 감사가 안 때부터 시효가 진행한다고 볼 수 없다고 하고(s18), 다른 각자 대표이사 등이 안 때를 기산점으로 잡아 시효 완성 여부를 다시 판단하라며 파기환송했다(s19~s21). 시효 완성 여부는 스스로 결론짓지 않았다. 안 날에 관한 적극적 판단도, 소 제기일을 적은 문장도 없다. 원심의 시효 완성 판단(s20)은 파기된 것이어서 전제로 쓸 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "망인의 불법행위를 안 때부터 망인에 대한 손해배상청구권의 소멸시효가 진행한다고 볼 수는 없다" -/
  f1 : w.basis = .tort

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2012Da20475
