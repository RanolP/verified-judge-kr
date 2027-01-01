import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2017-02-15 선고 2015두46963 (증여세부과처분취소(교차증여를 직접증여로 재구성하여 한 증여세부과처분의 취소를 구하는 사건))

원문: precedent-kr `세무/대법원/대법원_2017-02-15_2015두46963.md` (sha256 `ead78098206fce56…`).
문장 대장: `docs/nts47/ledger/2015두46963.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2015Du46963

namespace I2

/-!
## 쟁점 2015두46963-2 — 검증용(사후 검증)

법원의 결론: 위법
[s41] 원문: "과소신고가산세의 산정방법 등에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다"

이 판결이 스스로 세운 법리로 증명함: modifiedFormula
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s40] 원문: "재차 증여에 관한 과소신고가산세를 산정하여" -/
  f1 : w.kind = some .underReport
  /-- [s40] 원문: "재차 증여의 과소신고분 4,000주에 관하여는 구 국세기본법 제47조의3 제1항의 산식을 적용하고, 종전 증여의 합산신고 미이행분 4,000주에 관하여는 제47조의3 제3항에 따른 수정된 산식을 적용하여 각각 계산한 세액을 더하는 방식" -/
  f2 : w.splitFormula = some true

theorem holding (w : World) (hf : Findings w) : ¬ Lawful w := by
  intro h
  exact h.2.2.2.1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .underReport
    splitFormula := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.PenaltyKind.Cases.C2015Du46963
