import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1988-03-08 선고 85도1518 (특정범죄가중처벌등에관한법률위반,부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1988-03-08_85도1518.md` (sha256 `19290fcd6c34e162…`).
문장 대장: `docs/badcheck2/ledger/85도1518.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C85Do1518

namespace I1

/-!
## 쟁점 85도1518-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s23] 원문: "원심이 동 피고인을 부정수표단속법위반죄로 처단하였음은 정당하고"

**미증명** (other): 순환: 다툰 점이 지급되지 않으리라는 결과의 예견인데, 규칙에서 예견(foresaw)은 평가로만 받는다. 법원은 당좌예금 확보책이 엿보이지 않는다는 사정에서 죄를 인정했지만(s22, s23) 규칙에는 그 사실에서 예견을 끌어내는 길과 그 사실을 옮길 필드가 없다. 발행·제시·지급거절의 인정 구절도 없다.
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

end VJK.Crim.BadCheck.Cases.C85Do1518
