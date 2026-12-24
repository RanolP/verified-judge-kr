import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 2013-07-11 선고 2011두7311 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-07-11_2011두7311.md` (sha256 `8e6dd447d22a34a5…`).
문장 대장: `docs/adm19/ledger/2011두7311.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C2011Du7311

namespace I1

/-!
## 쟁점 2011두7311-1 — 보정용

법원의 결론: 그 행위(부분)는 항고소송의 대상이 된다
[s19] 원문: "이 사건 2007. 3. 6.자 징수처분이 이 사건 2008. 5. 14.자 징수처분에 흡수되어 독립한 존재가치를 잃는다고 볼 수 없고"

이 판결이 스스로 세운 법리로 증명함: separate_units
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 2007. 3. 6.자 징수처분의 취소를 구하고 있던" -/
  f1 : w.act = some (.determination .first)
  /-- [s16] 원문: "원고에게 납세고지하는 이 사건 2007. 3. 6.자 징수처분" -/
  f2 : w.first.noticed = some true
  /-- [s16] 원문: "원천징수분 법인세 8,883,246,360원" -/
  f3 : w.withholdingCollection = some true
  /-- [s16] 원문: "이 사건 주식 양도소득 중 소외 6 회사의 주주인 소외 2 회사의 투자자로서 우리나라와 조세조약을 체결하지 아니한 케이만군도에 소재하는 유한 파트너십(Limited Partnership)인 소외 10 회사(소외 2 회사에 대한 지분 66.67%를 보유하였다. 이하 ‘소외 10 회사’라 한다)에 귀속된 부분(21.32%)과 소외 6 회사의 주주인 소외 3 회사의 배후 투자자들[소외 3 회사에 대한 지분을 모두 보유한 케이만군도 법인인 소외 11 회사의 투자자들을 말한다] 중 우리나라와 조세조약이 체결되지 아니하거나 조세조약상 주식 양도소득에 대하여 거주지국 과세 규정이 없어 국내세법이 적용되는 케이만군도, 싱가포르 등의 거주자들(이하 ‘AOF 귀속 과세대상 투자자들’이라 한다)에게 귀속된 부분(5.24%, 이하 이 부분 주식 양도소득을 ‘AOF 귀속 과세대상소득’이라 한다)에 대한 원천징수분 법인세 8,883,246,360원" -/
  f4 : w.first.objects = [1, 2]
  /-- [s17] 원문: "징수처분을 하지 아니하였던 부분(10.64%)은 소외 12 회사의 투자자들이 그 실질적인 귀속자라는 이유로, 소외 12 회사의 투자자들 중 우리나라와 조세조약을 체결하지 아니한 홍콩 법인인 소외 13 회사에 귀속된 부분(6.38%)에 대한 원천징수분 법인세 2,133,852,100원" -/
  f5 : w.second.objects = [3]

theorem holding (w : World) (hf : Findings w) : Reviewable w := by
  exact .separateCollection hf.f1 hf.f2 ⟨hf.f3, by simp [hf.f4], by simp [hf.f5], by simp [hf.f4, hf.f5]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some (.determination .first)
    withholdingCollection := some true
    first := { noticed := some true, objects := [1, 2] }
    second := { objects := [3] } }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.TaxAction.Ledger.Cases.C2011Du7311
