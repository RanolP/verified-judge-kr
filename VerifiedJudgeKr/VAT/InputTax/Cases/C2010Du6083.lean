import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2011-01-27 선고 2010두6083 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-01-27_2010두6083.md` (sha256 `5508ccf818883576…`).
문장 대장: `docs/vat17/ledger/2010두6083.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2010Du6083

namespace I1

/-!
## 쟁점 2010두6083-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s11] 원문: "그 부분 부과처분이 적법하다고 본 원심의 결론은 정당하다"

**미증명** (no_facts): 분양대행수수료가 면세사업에도 쓰였다는 법원 인정 구절이 없다. s10의 겸영·공제 사실은 2차 세무조사의 적발 내용이고, 법원의 다툼은 재조사 금지였다.
-/

end I1

end VJK.VAT.InputTax.Cases.C2010Du6083
