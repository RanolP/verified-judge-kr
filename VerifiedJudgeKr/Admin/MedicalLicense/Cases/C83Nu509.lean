import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 1983-12-27 선고 83누509 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1983-12-27_83누509.md` (sha256 `4985dfe7e668239f…`).
문장 대장: `docs/med66/ledger/83누509.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C83Nu509

namespace I1

/-!
## 쟁점 83누509-1 — 검증용(사후 검증)

법원의 결론: 재량권을 일탈·남용했다
[s24] 원문: "2개월간 의사면허 자격정지처분을 한 것은 피고의 재량권의 범위를 일탈한 위법한 처분이라고 판단한 것인바, 기록과 대조하여 살펴보면 위 원심의 사실인정과 판단조처는 정당하게 긍인되고"

**미증명** (rule_gap): 재량권 일탈·남용은 제반 사정의 종합 판단이라 규칙이 없다. 고의가 아닌 과다청구라는 점, 처분기준이 경고·시정을 먼저 두었다는 점을 담을 어휘도 없다. 청구서를 간호보조원이 쓰고 원고가 날인해 내게 한 것이라 위반행위자 필드도 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1982.12.7 원고에게 대하여" -/
  f1 : w.dispDate = some 19821207
  /-- [s11] 원문: "의료법 제53조 제1항 제1호" -/
  f2 : w.ground = some .dignity

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 19821207
    ground := some .dignity }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C83Nu509
