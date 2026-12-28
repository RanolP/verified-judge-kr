import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2018-05-30 선고 2016도18311 (변호사법위반·특정경제범죄가중처벌등에관한법률위반(횡령))

원문: precedent-kr `형사/대법원/대법원_2018-05-30_2016도18311.md` (sha256 `c8e6e9ba21989a10…`).
문장 대장: `docs/confisc48/ledger/2016도18311.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2016Do18311

namespace I1

/-!
## 쟁점 2016도18311-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s18] 원문: "원심의 사실인정을 기초로 부가가치세 상당액을 추징의 대상으로 본 원심판단에 추징액 산정에 관한 법리를 오해한 잘못도 없다"

**미증명** (no_facts): 부가가치세로 납부했다는 것은 피고인의 주장을 소개하는 부분에만 나와 `flow = .cost`로 받을 수 없다. 대가를 어떤 형태로 받았는지(`asset`), 그 재산이 남아 있는지(`state`)를 말하는 인정사실도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "변호사법 제111조, 제116조" -/
  f1 : w.basis = .attorney116
  /-- [s15] 원문: "피고인이 알선수재에 이용한 각 공급계약이 실제 공급이 없는 형식적 계약에 해당함" -/
  f2 : w.link = some .fee
  /-- [s9] 원문: "이 사건 공소사실이 모두 유죄로 인정된다고 판단한 것은 정당하다" -/
  f3 : w.crimeFact = some .convicted
  /-- [s15] 원문: "피고인으로부터 326,238,000원을 추징하였다" -/
  f4 : w.ordered = some 326238000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .attorney116
    link := some .fee
    crimeFact := some .convicted
    ordered := some 326238000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2016Do18311
