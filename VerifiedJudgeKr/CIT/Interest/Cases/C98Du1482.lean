import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1999-05-25 선고 98두1482 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-05-25_98두1482.md` (sha256 `239f1b0903c23dbf…`).
문장 대장: `docs/cit28/ledger/98두1482.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C98Du1482

namespace I1

/-!
## 쟁점 98두1482-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s10] 원문: "같은 취지의 원심 판단은 정당하고"

**미증명** (no_facts): 취득일(대금청산일), 사업연도, 사용을 승낙받은 날이 판결문(s8~s13)에 없다. s13에는 비업무용으로 본 기간이 1993.12.27.까지였다는 것만 있다. 직접 사용하지 않았다는 것은 상고 논지(s12) 안에서만 나온다.
-/

end I1

end VJK.CIT.Interest.Cases.C98Du1482
