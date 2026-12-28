import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1970-04-14 선고 69도2461 (특정범죄가중처벌등에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_1970-04-14_69도2461.md` (sha256 `46e299935766ec62…`).
문장 대장: `docs/confisc48/ledger/69도2461.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C69Do2461

namespace I1

/-!
## 쟁점 69도2461-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s12] 원문: "피고인으로부터 그 가액을 추징할 수밖에 없을"

**미증명** (no_facts): 예금과 반환은 "소론과 같이 … 은행에 예금하였다 하여도", "증뢰자에게 반환하였다 하여도"라는 양보절로만 나온다(s11). 원심은 수표를 아내에게 주어 처분했다고 인정했고, 이 법원은 어느 쪽인지 정하지 않은 채 상고이유의 주장대로라도 추징해야 한다고 했다. 그래서 state와 flow의 인정 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "형법 제134조" -/
  f1 : w.basis = .bribe134
  /-- [s11] 원문: "피고인이 뇌물로 받은 본건 자기앞 당좌수표" -/
  f2 : w.asset = some .tangible
  /-- [s11] 원문: "피고인이 뇌물로 받은 본건 자기앞 당좌수표" -/
  f3 : w.link = some .bribeTaken
  /-- [s11] 원문: "피고인이 뇌물로 받은 본건 자기앞 당좌수표" -/
  f4 : w.side = some .taker
  /-- [s9] 원문: "피고인의 그 수수행위가 그 직무에 관련된 부정행위 임에는 변함이 없다할 것이고" -/
  f5 : w.crimeFact = some .convicted
  /-- [s9] 원문: "금40만원을 받은" -/
  f6 : w.quantifiable = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .bribe134
    asset := some .tangible
    link := some .bribeTaken
    side := some .taker
    crimeFact := some .convicted
    quantifiable := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C69Do2461
