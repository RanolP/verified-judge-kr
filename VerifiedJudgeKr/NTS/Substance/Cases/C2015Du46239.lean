import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2018-07-24 선고 2015두46239 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-07-24_2015두46239.md` (sha256 `9affe2736d36ba51…`).
문장 대장: `docs/nts14/ledger/2015두46239.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2015Du46239

namespace I1

/-!
## 쟁점 2015두46239-1 — 검증용(사후 검증)

법원의 결론: 과세처분이 위법하다
[s18] 원문: "이 사건 전환사채를 현물출자받은 것으로 봄이 타당하다"

**미증명** (rule_gap): 현물출자 계약의 실질이 전환권 행사와 같은지가 다툼이다. 특수관계 없음·상법 절차 이행·환율 급등 같은 사실에서 거래의 실질을 끌어내는 일반 법리가 없고(당사자가 선택한 법률관계 존중은 "특별한 사정"이 남는다), 현물출자로 본다는 판단은 결론 자체다. 해당 사실은 어휘에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "2008. 8. 29." -/
  f1 : w.date = some 20080829
  /-- [s10] 원문: "일본법인 인덱스홀딩스" -/
  f2 : .third ∈ w.titled

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.third],
    date := some 20080829 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2015Du46239
