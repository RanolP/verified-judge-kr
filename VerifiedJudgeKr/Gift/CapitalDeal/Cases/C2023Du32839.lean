import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2023-05-18 선고 2023두32839 (법인세부과처분등취소)

원문: precedent-kr `세무/대법원/대법원_2023-05-18_2023두32839.md` (sha256 `fc96e1906cc7ad56…`).
문장 대장: `docs/gift38/ledger/2023두32839.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2023Du32839

namespace I1

/-!
## 쟁점 2023두32839-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s28] 원문: "이 사건 각 처분이 위법하다고 판단한 원심의 결론은 정당"

이 판결이 스스로 세운 법리로 증명함: no_three_year_avg
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "불공정합병이 이루어졌으며, 그 과정에서 원고 회사의 주주인 비케이건설이 삼아디엔씨의 주주인 원고 2와 소외인에게 이익을 분여하였다는 이유로 부당행위계산 부인 규정에 따라 분여이익을 익금산입하여 2018. 10. 1. 원고 회사에 대하여 2016 사업연도 법인세 230,974,390원(가산세 포함)을 경정·고지하고, 소외인에게 소득금액 213,678,522원, 원고 2에게 소득금액 96,135,695원을 각 상여로 소득처분하고 원고 회사에 관련 소득금액변동통지를 하였으며, 같은 날 피고 세종세무서장은 원고 2에게 증여세 168,239,240원" -/
  f1 : w.basis = some .merger
  /-- [s13] 원문: "원고 회사는 2016. 10. 1. 비상장법인인 주식회사 삼아디엔씨(이하 ‘삼아디엔씨’라 한다)를 흡수합병하였는데" -/
  f2 : w.giftDate = some 20161001
  /-- [s11] 원문: "원고 회사는 2015. 9. 4. 비상장법인인 주식회사 선우디엔엠(이하 ‘선우디엔엠’이라 한다)을 흡수합병하였다" -/
  f3 : w.priorMergerOn = some 20150904
  /-- [s28] 원문: "구 상증세법 시행령 제56조 제1항의 가액을 기초로 하여 증여재산가액, 합병으로 인하여 분여받은 이익 등을 계산한 이 사건 각 처분" -/
  f4 : w.usedThreeYearAvg = true

theorem holding (w : World) (hf : Findings w) : w.exceptional ∨ ¬ Lawful w := by
  by_cases he : w.exceptional
  · exact Or.inl he
  · exact Or.inr fun h => he (h.profitBasis ⟨hf.f1, _, hf.f2, by decide, by decide, _, hf.f3, by decide, by decide⟩ hf.f4)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .merger
    giftDate := some 20161001
    priorMergerOn := some 20150904
    usedThreeYearAvg := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2023Du32839
