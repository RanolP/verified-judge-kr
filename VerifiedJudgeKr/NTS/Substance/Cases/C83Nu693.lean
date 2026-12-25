import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1984-04-24 선고 83누693 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-04-24_83누693.md` (sha256 `20013c903a47eda6…`).
문장 대장: `docs/nts14/ledger/83누693.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C83Nu693

namespace I1

/-!
## 쟁점 83누693-1 — hold-out(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s8] 원문: "과세처분을 정당하다고 판시한 원심조치"

**미증명** (rule_gap): 예정신고·확정신고를 하지 않으면 기준시가로 계산한다는 조문(구 소득세법 §23④·§45①, 시행령 §170)을 담은 규칙과 목표가 없다. 규칙을 두려면 §170④의 예외(실지거래가액이 확인되는 거래)와 양도일도 따져야 하는데 그 사실은 판결에 없다.
-/

end I1

end VJK.NTS.Substance.Cases.C83Nu693
