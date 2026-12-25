import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2013-07-11 선고 2011두4411 (법인세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-07-11_2011두4411.md` (sha256 `45bb68ec3ff0b990…`).
문장 대장: `docs/nts14/ledger/2011두4411.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2011Du4411

namespace I1

/-!
## 쟁점 2011두4411-1 — 보정용

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s19] 원문: "실질적인 귀속자가 아니라고 본 부분에는"

**미증명** (rule_gap): 실질 귀속자 판단이 다툼이다. 인정사실(자금·업무·시설)에서 "지배·관리 능력 없음"과 "실질 지배"를 끌어내는 일반 법리가 없고, 형식상 당사자·실질 주체라는 판단은 결론 자체다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "별도의 사무실과 직원이 없고" -/
  f1 : w.holderNoStaff = true
  /-- [s11] 원문: "AIG 모펀드의 투자위원회로부터 이 사건 주식의 취득에 관한 승인을 받았고" -/
  f2 : .behind ∈ w.managed
  /-- [s15] 원문: "AIG 라부안법인에 이 사건 주식의 양도대금" -/
  f3 : .holder ∈ w.titled
  /-- [s15] 원문: "2000. 7. 25." -/
  f4 : w.date = some 20000725

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    managed := [.behind],
    titled := [.holder],
    holderNoStaff := true,
    date := some 20000725 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두4411-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s24] 원문: "심리하여 이 사건 주식 양도소득에 대하여 AIG 모펀드를 납세의무자로 하여 법인세를 징수하여야 하는지 아니면 AIG 모펀드의 출자자들을 납세의무자로 하여 그 출자자들의 지위에 따라 소득세나 법인세를 징수하여야 하는지를 판단하였어야 했다"

**미증명** (court_undetermined): AIG 모펀드가 외국법인인지 심리하라며 파기환송했다. 이 쟁점의 holder는 AIG 모펀드다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "아시아지역에서 다수의 투자거래를 수행해 온 사실" -/
  f1 : .holder ∈ w.operated

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "실질적으로 지배·관리할 능력이 없는 명목상의 영리단체에 불과하다고 할 수 없다" -/
  a1 : ¬ w.holderIncapable

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    operated := [.holder],
    holderIncapable := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Substance.Cases.C2011Du4411
