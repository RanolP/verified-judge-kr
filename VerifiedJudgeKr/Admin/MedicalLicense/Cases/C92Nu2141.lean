import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 1993-04-13 선고 92누2141 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1993-04-13_92누2141.md` (sha256 `ef2a29cb03776f86…`).
문장 대장: `docs/med66/ledger/92누2141.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C92Nu2141

namespace I1

/-!
## 쟁점 92누2141-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 있다
[s9] 원문: "원고가 이에 이르지 아니하고 진료기록부에 기재하지 않은 병명을 추가하여 진단서를 발급한 것은 진료기록부의 성실한 유지, 보존을 규정한 의료법의 위 규정을 위반한 것으로 볼 수 있어"

이 판결이 스스로 세운 법리로 증명함: chart_duty
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 이에 이르지 아니하고 진료기록부에 기재하지 않은 병명을 추가하여 진단서를 발급한" -/
  f1 : w.actor = some .self
  /-- [s8] 원문: "의료법 제53조 제1항 제3호의 “기타 이 법 또는 이 법에 의한 명령에 위반한 때”에 해당한다고 하기 어려워 피고가 이를 의사면허자격정지처분의 사유로 삼은 것" -/
  f2 : w.ground = some .other
  /-- [s8] 원문: "당초 진료기록부에 기재하지 아니한 병명이 발견되자 진료기록부를 정리하지 아니한 채 거기에 기록된 병명에 새로 발견된 병명을 추가하여 진단서를 발급한" -/
  f3 : w.certUncharted = some true
  /-- [s8] 원문: "새로 발견된 병명을 추가하여 진단서를 발급한" -/
  f4 : w.docKind = some .certificate

theorem holding (w : World) (hf : Findings w) : SuspGroundMet w := by
  exact ⟨Or.inl hf.f1, _, hf.f2, by simp [GroundMet, ChartDutyBreach, hf.f3, hf.f4]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actor := some .self
    ground := some .other
    certUncharted := some true
    docKind := some .certificate }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 92누2141-2 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 있다
[s11] 원문: "위에 지적한 사항 외에는그 사실인정과 법률판단에 잘못이 있음을 발견할 수 없고"

**미증명** (vocab_gap): 순환: 하지 않은 물리치료비를 청구한 사실은 옮겼지만, 그것이 품위를 심하게 손상시키는 행위(제1호, 시행령 제21조 제1항 제4호)인지가 이 쟁점의 결론이고 원자 사실로 풀 규칙이 없다. 처분이 제1호를 들었다는 구절도 원심의 평가 문장에만 있다. 의료인 자신의 행위라는 데까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 개업의사로서" -/
  f1 : w.actor = some .self
  /-- [s8] 원문: "그 사고운전자에게 청구하면서 실제 하지도 아니한 물리치료비를 청구하는 등" -/
  f3 : w.billedUnperformed = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OwnAct w ∧ w.billedUnperformed = some true := by
  exact ⟨Or.inl hf.f1, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actor := some .self
    billedUnperformed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 92누2141-3 — 보정용

법원의 결론: 재량권을 일탈·남용했다
[s11] 원문: "피고의 이 사건 처분을 재량권일탈이라 하여 취소한 원심은 결론에 있어 정당하다 할 것이다"

**미증명** (rule_gap): 재량권 일탈·남용은 제반 사정의 종합 판단이라 규칙이 없다. 위반의 경미함과 공익·손실을 견준 판단이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "당초 진료기록부에 기재하지 아니한 병명이 발견되자 진료기록부를 정리하지 아니한 채 거기에 기록된 병명에 새로 발견된 병명을 추가하여 진단서를 발급한" -/
  f1 : w.certUncharted = some true
  /-- [s8] 원문: "그 사고운전자에게 청구하면서 실제 하지도 아니한 물리치료비를 청구하는 등" -/
  f2 : w.billedUnperformed = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    certUncharted := some true
    billedUnperformed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Admin.MedicalLicense.Cases.C92Nu2141
