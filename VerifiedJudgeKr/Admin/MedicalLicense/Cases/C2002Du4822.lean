import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2002-10-25 선고 2002두4822 (면허자격정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2002-10-25_2002두4822.md` (sha256 `77b6533bbccf4bbc…`).
문장 대장: `docs/med66/ledger/2002두4822.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2002Du4822

namespace I1

/-!
## 쟁점 2002두4822-1 — 보정용

법원의 결론: 재량권을 일탈·남용하지 않았다
[s8] 원문: "원심이 이 사건 처분에 재량권 일탈·남용의 위법이 없다고 본 조치는 정당하고"

**미증명** (rule_gap): 재량권 일탈·남용은 제반 사정의 종합 판단이라 규칙이 없다. 대가가 없었고 정상 분만했다는 사정과 입법 취지·공익을 견준 판단이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "피고가 1999. 7. 26. 법 제52조 제1항 제5호" -/
  f1 : w.dispDate = some 19990726
  /-- [s7] 원문: "원고가 이 사건 태아 성감별행위로 처음 적발되었고" -/
  f2 : w.fetalSex = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 19990726
    fetalSex := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C2002Du4822
