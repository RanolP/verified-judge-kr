import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1985-08-13 선고 84누510 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-08-13_84누510.md` (sha256 `d322fa1cd72460e3…`).
문장 대장: `docs/gift45/ledger/84누510.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C84Nu510

namespace I1

/-!
## 쟁점 84누510-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s10] 원문: "위 법조는 1982.1.1.부터 시행되도록 규정되어 있으므로 위 법조를 이 사건에 적용할 여지가 없으며"

**미증명** (no_facts): 법원은 1981. 12. 31. 개정 상속세법 제32조의2가 1982. 1. 1.부터 시행되므로 이 사건에 적용할 여지가 없다고만 했다(s10). 규칙으로 이를 끌어내려면 명의자 앞으로 등기등을 한 날이 1982. 1. 1. 전이라는 인정사실이 있어야 하는데, 판결문에는 건축분양을 시작한 때(1978.9.경)만 있고 등기일이 없다. 과세 대상인 대지가 원고들 명의로 등기되었다는 구절도 없다(원고들 이름으로 한 것은 연립주택의 건축허가·소유권보존등기·분양계약이다). '적용할 여지가 없다'는 구절은 결론 자체여서 판단 전제(¬ Has w 3474 19820101)로 받지 않았다. 신탁법상 신탁이 아니라는 판단 구절도 없어 1982년 전 구법(OldTrust) 불해당도 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고들이 실질상 이 사건 대지를 증여받은 것이라고 보아서 한 피고의 이 사건 과세처분" -/
  f1 : w.asset = .land

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .land }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C84Nu510
