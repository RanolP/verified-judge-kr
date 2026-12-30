import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2001-10-09 선고 2001두953 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2001-10-09_2001두953.md` (sha256 `c61f2b99e045b052…`).
문장 대장: `docs/med66/ledger/2001두953.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2001Du953

namespace I1

/-!
## 쟁점 2001두953-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 있다
[s8] 원문: "재량에 의하여 법 제53조 제1항 제6호에 해당하는 것으로 보아 면허자격을 정지하는 것이 법에 의하여 반드시 금지되어 있다고 해석할 것은 아니므로"

**미증명** (no_facts): 법리(fetal_sex_choice)는 규칙에 있으나 적용할 인정사실이 없다. 태아 성감별을 했다는 것은 처분의 이유로만 적혀 있고 그 행위를 인정했다는 구절이 없다. 처분이 근거로 든 것도 제52조 제1항 제5호와 규칙이어서 처분사유를 제53조 제1항 제6호(other)로 옮길 구절이 없다.
-/

end I1

end VJK.Admin.MedicalLicense.Cases.C2001Du953
