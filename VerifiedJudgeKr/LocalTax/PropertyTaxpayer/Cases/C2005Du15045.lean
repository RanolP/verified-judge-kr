import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 2006-03-23 선고 2005두15045 (재산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-03-23_2005두15045.md` (sha256 `f3c48cfecff71232…`).
문장 대장: `docs/prop107/ledger/2005두15045.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C2005Du15045

namespace I1

/-!
## 쟁점 2005두15045-1 — 보정용

법원의 결론: 지목된 사람이 납세의무자다(파기환송은 그 방향)
[s12] 원문: "원고는 이 사건 건물에 대한 ‘사실상의 소유자’라고 봄이 상당하며"

**미증명** (rule_gap): 무상양여계약을 체결하고 소유권이전청구권 가등기를 마친 사람이 사실상 소유자가 되는 일반 규칙이 판결문에 없다. 판결은 사실 적용 문장에서 사용·수익·처분권이 원고에게 있다고 판단했고, 그 판단을 전제로 받으면 결론과 같다. 무상승계취득은 계약일이라는 시행령 제73조 제2항을 준용한 판결(94누13831, 98두14549)은 종합토지세 사건이고 증여가 아니다. 계약만으로 재산세의 사실상 소유자가 된다고 하면 판결이 든 가등기와 사용·수익·처분권이 빠져 근거보다 넓다(78누168은 증여받은 뒤 직접 지배·사용한 사정을 들었다. 2027-01 검토).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "납세기준일인 2003. 6. 1." -/
  f1 : w.taxDate = 20030601

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 20030601 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyTaxpayer.Cases.C2005Du15045
