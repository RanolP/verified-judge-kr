import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1990-08-14 선고 90도1317 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1990-08-14_90도1317.md` (sha256 `430904440e14d8ac…`).
문장 대장: `docs/badcheck2/ledger/90도1317.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C90Do1317

namespace I1

/-!
## 쟁점 90도1317-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s11] 원문: "부정수표단속법 제2조 제2항 위반의 범죄를 구성하지 않는다"

**미증명** (rule_gap): 법원은 은행이 지급거절사유를 예금부족으로 했더라도 보전처분 뒤의 제시여서 거절이 법에 의한 지급제한에 따른 것이면 죄가 되지 않는다고 보았다(s10, s11). 규칙의 refusal은 은행이 적은 사유여서, 적힌 사유와 실제 사유가 다를 때 실제 사유로 판단한다는 법리와 보전처분 뒤의 제시라는 사실을 담지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m3] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C90Do1317
