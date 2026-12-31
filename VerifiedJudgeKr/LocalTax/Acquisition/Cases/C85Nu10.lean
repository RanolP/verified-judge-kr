import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1987-06-23 선고 85누10 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-06-23_85누10.md` (sha256 `e4b85864a4b53070…`).
문장 대장: `docs/acq7/ledger/85누10.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C85Nu10

namespace I1

/-!
## 쟁점 85누10-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s16] 원문: "이 사건 취득세의 중세율의 추징은 적법하다고 판단한 조처는 정당하고"

이 판결이 스스로 세운 법리로 증명함: luxury_third_party
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 토지를 대금 286,125,000원에 경락취득하여" -/
  f1 : w.subject = .property
  /-- [s11] 원문: "이 사건 토지를 대금 286,125,000원에 경락취득하여" -/
  f2 : w.cause = .sale
  /-- [s11] 원문: "이 사건 토지를 대금 286,125,000원에 경락취득하여" -/
  f3 : w.buyerParty
  /-- [s11] 원문: "1981.5.25. 이 사건 토지를 대금 286,125,000원에 경락취득하여" -/
  f4 : w.acqDay = some 19810525
  /-- [s11] 원문: "1982.7.1. 골프연습장을 설치 운영함에 따라" -/
  f5 : w.luxuryDay = some 19820701
  /-- [s11] 원문: "위 소외인이 원고로부터 이사건 토지의 사용승낙을 얻어" -/
  f6 : w.luxuryInstaller = some .thirdWithConsent

theorem holding (w : World) (hf : Findings w) : LuxuryAttributed w := by
  exact ⟨⟨19810525, 19820701, hf.f4, hf.f5, by decide, by decide, by decide⟩, Or.inr hf.f6⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := .sale
    buyerParty := True
    acqDay := some 19810525
    luxuryDay := some 19820701
    luxuryInstaller := some .thirdWithConsent }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C85Nu10
