import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2006-09-08 선고 2005두50 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-09-08_2005두50.md` (sha256 `fefb4fc43494e3c9…`).
문장 대장: `docs/nts22/ledger/2005두50.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2005Du50

namespace I1

/-!
## 쟁점 2005두50-1 — 보정용

법원의 결론: 납세자의 주장을 배척한다
[s16] 원문: "위 개정규정의 적용이 소급과세 금지원칙이나 신뢰보호의 원칙에 위배됨을 전제로 하는 원고의 이 부분 상고이유에 관한 주장은 이유 없다"

**미증명** (no_facts): 개정규정이 1996. 12. 31. 공포·시행된 것(s14)은 있으나 원고 법인의 1996 사업연도 종료일이 판결문에 없다. 빠진 사실: 사업연도 종료일. 법인의 사업연도는 역년과 다를 수 있어 1996. 12. 31.로 채우지 않는다.
-/

end I1

end VJK.NTS.Correction.Cases.C2005Du50
