import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 1997-10-10 선고 97누4203 (종합토지세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-10-10_97누4203.md` (sha256 `252a3d0e8cdfde90…`).
문장 대장: `docs/prop107/ledger/97누4203.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C97Nu4203

namespace I1

/-!
## 쟁점 97누4203-1 — hold-out(사후 검증)

법원의 결론: 지목된 사람이 납세의무자다(파기환송은 그 방향)
[s22] 원문: ""토지를 사실상 소유하고 있는 자"는 향교재단이라고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: hyanggyo_property
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m3] 원문: "지방세법 제234조의9 제1항" -/
  f1 : 19900101 ≤ w.taxDate
  /-- [s8] 원문: "당초 밀양향교의 기본재산이었다가 향교재산법의 시행에 따라 그 소유명의가 원고재단 앞으로 경료된 토지" -/
  f2 : w.holding = some .hyanggyoFoundation

theorem holding (w : World) (hf : Findings w) : Liable w := by
  exact Or.inl ⟨Or.inl (Nat.le_trans (by decide) hf.f1), ActualOwner.hyanggyo hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 19960601
    holding := some .hyanggyoFoundation }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyTaxpayer.Cases.C97Nu4203
