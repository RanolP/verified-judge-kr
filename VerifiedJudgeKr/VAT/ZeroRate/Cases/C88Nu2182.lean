import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 1988-12-20 선고 88누2182 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-12-20_88누2182.md` (sha256 `7cd7cb5d15623071…`).
문장 대장: `docs/vat21/ledger/88누2182.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C88Nu2182

namespace I1

/-!
## 쟁점 88누2182-1 — hold-out(사후 검증)

법원의 결론: 영세율을 적용하지 않는다
[s20] 원문: "원고의 임가공용역공임은 영세율이 적용될 수 없으며"

이 판결이 스스로 세운 법리로 증명함: exporter_direct
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "무역거래법에 의하여 수출업자로 등록된 소외 세방산업이 다른 종합무역상사에게 내국신용장에 의하여 공급하는 이 사건 재화" -/
  f1 : w.contractor = some .suppliesOther

theorem holding (w : World) (hf : Findings w) : ¬ DirectProcessing w := by
  intro h
  simp [DirectProcessing, hf.f1] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    contractor := some .suppliesOther }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.ZeroRate.Cases.C88Nu2182
