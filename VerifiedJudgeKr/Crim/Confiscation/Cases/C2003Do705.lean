import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2003-05-30 선고 2003도705 (농업협동조합법위반)

원문: precedent-kr `형사/대법원/대법원_2003-05-30_2003도705.md` (sha256 `d4395f0148037c2e…`).
문장 대장: `docs/confisc48/ledger/2003도705.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2003Do705

namespace I1

/-!
## 쟁점 2003도705-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s13] 원문: "현금 6,000만 원(증 제1호)의 몰수의 효력에 영향을 미칠 수 없다고 판단한 것은 앞서 본 법리에 따른 것으로서 정당하고"

**미증명** (no_facts): 현금이 누구의 것인지(OwnerOk)와 유죄 판결이 있었다는 것(NexusOk)을 말하는 구절이 없다. ObjectOk는 f1~f3에서 나오지만 상고이유 제3점에서 다툰 인정(f3)을 되풀이하는 것이고 압수의 적법 여부라는 핵심을 담지 않아 부분 증명으로 두지 않았다. World에는 압수의 적법 여부를 적는 필드가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "형법 제48조 제1항 제1호 소정의" -/
  f1 : w.basis = .code48
  /-- [s9] 원문: "현금 6,000만 원(증 제1호)은" -/
  f2 : w.asset = some .tangible
  /-- [s9] 원문: "피고인이 판시 농협조합장 선거의 선거인들에게 제공하려고 준비한 7,200만 원 중 실제로 선거인에게 제공하고 남은 돈이라고 인정" -/
  f3 : w.link = some .prepared
  /-- [s13] 원문: "현금 6,000만 원(증 제1호)을 압수하였다" -/
  f4 : w.state = some .present

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .code48
    asset := some .tangible
    link := some .prepared
    state := some .present }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2003Do705
