import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 1990-01-25 선고 89누1902 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1990-01-25_89누1902.md` (sha256 `c4181f7aea655a91…`).
문장 대장: `docs/med66/ledger/89누1902.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C89Nu1902

namespace I1

/-!
## 쟁점 89누1902-1 — 검증용(사후 검증)

법원의 결론: 재량권을 일탈·남용했다
[s18] 원문: "12개월간 의사면허자격정지라는 무거운 행정처분을 한 것은 너무 가혹하여 재량권의 한계를 일탈한 것으로서 위법한 처분이라고 보는 것이 상당하므로"

**미증명** (rule_gap): 재량권 일탈·남용은 제반 사정의 종합 판단이라 규칙이 없다. 부당청구액과 비율을 처분기준과 견주는 어휘도 없다. 진료하지 않은 환자의 진료비를 청구했다는 것은 처분사유의 기재로만 나와 인정사실로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "1987.5.1. 원고에 대하여" -/
  f1 : w.dispDate = some 19870501
  /-- [s14] 원문: "의료법 제53조 제1항 제1호 등에 의하여" -/
  f2 : w.ground = some .dignity

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 19870501
    ground := some .dignity }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C89Nu1902
