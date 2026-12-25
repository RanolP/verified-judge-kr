import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2015-10-29 선고 2010두1804 (수정신고서및과오납부세액환부청구반려처분취소등)

원문: precedent-kr `세무/대법원/대법원_2015-10-29_2010두1804.md` (sha256 `c3648c739d9df816…`).
문장 대장: `docs/acq7/ledger/2010두1804.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2010Du1804

namespace I1

/-!
## 쟁점 2010두1804-1 — 검증용(사후 검증)

법원의 결론: 성립하지 않는다
[s15] 원문: "산정 방법에 관한 법리를 오해한 위법이 있다"

**미증명** (rule_gap): 다툼은 일반분양분 토지 중 제3자 매입 토지(이중신고 부분)의 면적 산정 방법이다. 규칙은 납세의무 성립만 다루고 과세 면적 산정이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "조합원으로부터 신탁받은 토지와 제3자로부터 추가로 매입한" -/
  f1 : w.subject = .property

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2010Du1804
