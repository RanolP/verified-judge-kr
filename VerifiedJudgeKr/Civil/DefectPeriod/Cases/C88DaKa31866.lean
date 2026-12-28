import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 1990-03-09 선고 88다카31866 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1990-03-09_88다카31866.md` (sha256 `f84f5b826c0d40cb…`).
문장 대장: `docs/sale573/ledger/88다카31866.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C88DaKa31866

namespace I1

/-!
## 쟁점 88다카31866-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s38] 원문: "같은 취지의 원심판단은 정당하고 반대되는 피고소송대리인의 주장은 이유없다"

**미증명** (no_facts): 원고가 재판 외에서 하자를 들어 권리를 행사한 날도, 소를 제기한 날도 판결문에 없다. 대법원은 제670조의 기간이 출소기간이 아니라는 법리와 원심이 정당하다는 결론만 적었다(s36-s38). 원심이 인정한 행사 사실도 소개되어 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건과 같은 불대체물의 제작공급에 관하여 이를 도급으로 본 위와 같은 판단은 정당하고" -/
  f1 : w.basis = some .work
  /-- [s12] 원문: "원고의 주문에 따라서 피고 소유의 재료를 사용하여 특수하게 만든 자동차부품" -/
  f2 : w.workKind = some .other
  /-- [s9] 원문: "1984.2.10. 까지 사이에 계속하여 피고로부터 위 제품을 공급받아온 사실" -/
  f3 : w.delivered.by_ = some 19840210

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "이 사건 하자가 육안으로도 쉽게 확인될 수 있는 정도의 간단한 것도 아니고 엑스선을 투시하거나, 제품을 해체하여 보지 않으면 발견하기 어려운 성질의 것" -/
  a1 : w.hidden = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .work
    workKind := some .other
    delivered := ⟨none, some 19840210⟩
    hidden := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C88DaKa31866
