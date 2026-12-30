import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2000-09-26 선고 99다48429 (명의개서절차이행)

원문: precedent-kr `민사/대법원/대법원_2000-09-26_99다48429.md` (sha256 `7dfe4a66cda03e36…`).
문장 대장: `docs/corpnull429/ledger/99다48429.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C99Da48429

namespace I1

/-!
## 쟁점 99다48429-1 — 검증용(사후 검증)

법원의 결론: 주권발행 전 주식 양도가 회사에 효력이 있다
[s20] 원문: "이 사건 양도제한약정은 무효라고 할 것이고, 피고는 그와 같은 무효인 양도제한약정을 들어 이 사건 명의개서청구를 거부할 수는 없는 것이다"

**미증명** (rule_gap): 쟁점은 제335조 제1항 단서와 양도를 전면 금지한 약정의 효력이다. 규칙은 제335조 제3항(주권발행 전 양도)만 다루고, 이사회 승인이나 양도제한약정의 효력은 담고 있지 않다(TransferOk의 설명).
-/

end I1

end VJK.Civil.CorpNullity.Cases.C99Da48429
