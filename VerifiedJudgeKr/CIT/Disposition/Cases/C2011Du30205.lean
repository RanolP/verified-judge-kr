import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2012-06-28 선고 2011두30205 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-06-28_2011두30205.md` (sha256 `0351445c88102c33…`).
문장 대장: `docs/cit67/ledger/2011두30205.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2011Du30205

namespace I1

/-!
## 쟁점 2011두30205-1 — 보정용

법원의 결론: 처분(과세)을 위법하다고 보았다
[s10] 원문: "위 대여금이 사외에 유출된 것이 분명하다고 보기는 어렵다"

**미증명** (rule_gap): 특수관계가 소멸한 대여금 미회수가 폐업에 따른 잔여재산 분배였는지의 문제다. 규칙의 사외유출 요건에는 이 유형이 없고, '분명하다고 보기 어렵다'를 전제로 받으면 순환이다. 기본통칙은 근거가 될 수 없다는 부분은 소득처분 규칙 밖이다.
-/

end I1

end VJK.CIT.Disposition.Cases.C2011Du30205
