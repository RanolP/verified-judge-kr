import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1993-11-23 선고 93누15113 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-11-23_93누15113.md` (sha256 `c38a433d6691bd4b…`).
문장 대장: `docs/metro13/ledger/93누15113.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C93Nu15113

namespace I2

/-!
## 쟁점 93누15113-2 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s20] 원문: "위 부동산이 등록세중과대상이 아니라고 한 원심판단 또한 당원과 같은 취지에서 한 판단으로 정당하다"

**미증명** (no_facts): 관광호텔업이 구 시행령 제101조 제1항 각 호의 중과 제외 업종이라고 말하는 구절이 판결문에 없다(s13은 일반 법리, s20은 '관광호텔업 수행에 필요적으로 소요되는 고정재산'이라고만 했다). 그래서 `ExemptUse w`의 `exemptIndustry`를 받을 수 없다. 처분의 근거 조항, 설립·설치 등 계기, 부동산 소재지를 적은 인정사실 문장도 없다. 제1, 2부동산의 취득·등기일(1988.5.17., 같은 해 9.30.)은 부동산이 둘이라 한 세계의 날짜로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s20] 원문: "이 사건 제1, 2부동산등기는 등록세중과대상에서 제외되어야 한다고 판단하였는바" -/
  f4 : w.tax = .registration

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "위 부동산은 법인의 관광호텔업 수행에 필요적으로 소요되는 고정재산재적 성질을 갖는 것으로서" -/
  a1 : w.directUse

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    directUse := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Metro.Cases.C93Nu15113
