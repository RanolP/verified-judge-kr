import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2012-12-27 선고 2012두19229 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-12-27_2012두19229.md` (sha256 `773ca788ce329405…`).
문장 대장: `docs/acq7/ledger/2012두19229.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2012Du19229

namespace I1

/-!
## 쟁점 2012두19229-1 — 보정용

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s11] 원문: "그 취득시기에 관한 법리를 오해한 위법이 있고"

이 판결이 스스로 세운 법리로 증명함: permit_zone_time
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고는 소외 회사의 발행주식" -/
  f1 : w.subject = .shares
  /-- [s8] 원문: "2006. 12. 29.부터 2007. 4. 19.까지 매도인에게 잔금 총 177,107,748,105원을 지급한 사실" -/
  f2 : w.corpPaidDay = some 20070419
  /-- [s8] 원문: "2007. 10. 9. 추가로 22,260주를 취득하여" -/
  f3 : w.shareDay = some 20071009
  /-- [s8] 원문: "2009. 1. 8.과 2009. 1. 30.에 토지거래계약허가를 받았고, 그 나머지 부분은 2009. 1. 30. 토지거래계약허가구역에서 해제된 사실" -/
  f4 : w.corpPermit = some .laterCured

theorem holding (w : World) (hf : Findings w) : CorpHeldAtShareDay w := by
  exact ⟨⟨20070419, 20071009, hf.f2, hf.f3, by decide⟩, Or.inr hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares
    shareDay := some 20071009
    corpPaidDay := some 20070419
    corpPermit := some .laterCured }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2012Du19229
