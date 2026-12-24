import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2017-04-13 선고 2015두44158 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-04-13_2015두44158.md` (sha256 `d0dfb61b6e830b82…`).
문장 대장: `docs/nts47/ledger/2015두44158.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2015Du44158

namespace I1

/-!
## 쟁점 2015두44158-1 — 검증용(사후 검증)

법원의 결론: 위법
[s16] 원문: "조세포탈의 목적에서 비롯된 부정한 적극적인 행위로 볼 수 없다고 판단한 결론은 정당하고"

**미증명** (other): 대법원은 "원심의 이유 설시에 다소 적절하지 아니한 부분은 있으나" 결론만 정당하다고 했다(s16). 원심의 개별 사정(① 조세포탈 목적이 있다고 볼 사정이 없음 등) 가운데 어느 것을 수긍했는지 알 수 없고, 수긍이 분명한 것은 "목적에서 비롯된 적극적 행위가 아니다"라는 결론뿐이라 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "양도소득세 부당무신고가산세 부과처분" -/
  f1 : w.kind = some .noReturn
  /-- [s15] 원문: "주식회사 진로발효(이하 ‘진로발효’라 한다) 주식 중 일부를 소외 2 외 5인에게 명의신탁하였고" -/
  f2 : w.nomineeUse = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .noReturn
    nomineeUse := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015두44158-2 — 검증용(사후 검증)

법원의 결론: 위법
[s16] 원문: "조세포탈의 목적에서 비롯된 부정한 적극적인 행위로 볼 수 없다고 판단한 결론은 정당하고"

**미증명** (other): 쟁점 1과 같은 이유(s16의 유보된 수긍). 수긍이 분명한 것은 결론뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "종합소득세 부당과소신고가산세 부과처분" -/
  f1 : w.kind = some .underReport
  /-- [s15] 원문: "진로발효가 지급하는 이자 및 배당소득이 명의수탁자에게 자동으로 입금됨에 따라 소득세가 명의수탁자 명의로 자동 공제된" -/
  f2 : w.nomineeUse = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .underReport
    nomineeUse := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2015두44158-3 — 검증용(사후 검증)

법원의 결론: 위법
[s19] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (other): 수긍된 원심 평가는 "사용처 불분명 인출금 누락은 단순 누락에 불과할 뿐 부당한 방법의 과소신고가 아니다"(s18)로, 그 하나가 곧 결론이다. 그 앞의 사정(차명계좌 잔액 포함 신고, 세무조사 뒤에야 명의신탁을 구체적으로 앎)에서 단순 누락을 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "상속세 부당과소신고가산세 부과처분" -/
  f1 : w.kind = some .underReport
  /-- [s18] 원문: "소외 2, 소외 3 명의로 된 차명계좌의 잔액 등을 상속재산에 포함시켰던 점" -/
  f2 : w.inheritanceOrGift = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .underReport
    inheritanceOrGift := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.PenaltyKind.Cases.C2015Du44158
