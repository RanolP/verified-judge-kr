import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1984-04-10 선고 83누633 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-04-10_83누633.md` (sha256 `3fff9895f44e44c0…`).
문장 대장: `docs/nts14/ledger/83누633.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C83Nu633

namespace I1

/-!
## 쟁점 83누633-1 — hold-out(사후 검증)

법원의 결론: 과세처분이 위법하다
[s10] 원문: "원고를 이 사건 양도소득의 실질적 귀속자라고는 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: property_manager
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1978.12.20 서울가정법원으로부터 재산관리인의 권한초과행위허가를 얻어 1979.6.5. 이를 소외 3, 소외 4 등에게 매도한" -/
  f1 : .holder ∈ w.soldAsPropertyManager
  /-- [s8] 원문: "1979.6.5" -/
  f2 : w.date = some 19790605

theorem holding (w : World) (hf : Findings w) : PropertyManagerNotTransferor w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    soldAsPropertyManager := [.holder],
    date := some 19790605 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C83Nu633
