import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2006-02-10 선고 2003다41555 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2006-02-10_2003다41555.md` (sha256 `7c4717574baf8f4a…`).
문장 대장: `docs/copyright/ledger/2003다41555.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2003Da41555

namespace I1

/-!
## 쟁점 2003다41555-1 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s10] 원문: "이 사건 CD들은 위 부칙에서 말하는 계속 이용이 가능한 2차적 저작물에 해당한다고 할 수 없으므로"

이 판결이 스스로 세운 법리로 증명함: digitized_record
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "외국에서 녹음한 아날로그 음원을 가지고 디지털 샘플링 작업을 하면서" -/
  f1 : w.digitizedFromAnalog
  /-- [s10] 원문: "실제 연주에 근사한 음질을 재현하기 위하여 여러 가지 기술을 이용하여 기존의 잡음을 제거하고 나아가 일부 손상된 부분을 회복시키되 연주의 속도, 리듬, 가락 등에는 아무런 변화를 주지 않은 것" -/
  f2 : w.digitizingOnlyCleanedSound

theorem holding (w : World) (hf : Findings w) : NotNewDerivativeRecord w := by
  exact .digitizedOnly hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    digitizedFromAnalog := True
    digitizingOnlyCleanedSound := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2003다41555-2 — 보정용

법원의 결론: 저작권 침해 성립 여부가 아닌 쟁점(손해액·계약 해석·절차·다른 법령)
[s12] 원문: "기록에 비추어 살펴보면, 원고는 자신이 판매한 CD 세트 중 이 사건 CD들을 포함한 상당수의 CD들이 원래 그라모폰사에서 녹음한 아날로그 방식의 음반을 가지고 디지털 샘플링을 함으로써 만들어진 것이라는 사정을 알고 있었으므로, 위 CD 세트를 판매함에 있어서는 마땅히 스스로 그라모폰사의 저작권(원심은 저작인접권이라고 판시하고 있으나, 앞서 본 바와 같이 1986. 12. 31. 법률 제3916호로 전문 개정되기 전의 저작권법 제2조는 음반을 저작물의 하나로 규정하였고, 위 전문 개정된 저작권법은 제61조에서 음반을 저작인접권에 의하여 보호되는 것으로 규정하면서도 그 부칙 제2조 제2항은 음반에 대하여 종전의 규정을 적용한다고 규정하고 있으므로 저작권으로 보는 것이 옳다고 할 것이다.)을 침해하지 않는지에 관하여 살펴보았어야 한다고 할 것이므로, 원심이 그 판시와 같은 이유로 그라모폰사의 음반에 대한 독점적인 복제·판매권한을 가진 피고가 원고 및 원고의 거래처에 저작권침해의 경고를 하였다고 하더라도 이를 위법하다고 할 수 없다는 이유로 원고의 이 사건 손해배상청구를 배척한 조치는 정당하고 거기에 불법행위의 성립에 관한 법리를 오해한 잘못이 없다."

**미증명** (rule_gap): 저작권 침해 경고가 불법행위가 되는지의 문제다. 불법행위(위법성) 규칙이 없다.
-/

end I2

end VJK.Copyright.Ledger.Cases.C2003Da41555
