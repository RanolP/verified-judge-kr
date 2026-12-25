import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2005-05-12 선고 2003두15300 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-05-12_2003두15300.md` (sha256 `a7e75a88571973ef…`).
문장 대장: `docs/cit67/ledger/2003두15300.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2003Du15300

namespace I1

/-!
## 쟁점 2003두15300-1 — 보정용

법원의 결론: 처분(과세)을 위법하다고 보았다
[s11] 원문: "이 사건 매출누락금액이 원고에게 현실적으로 귀속되었다고 인정하기는 어렵다고 할 것이다"

**미증명** (other): 다툼은 원고가 판매대금·공사대금을 현실로 받았는지의 증명 여부 자체이고, 법원의 판단('귀속되었다고 인정하기 어렵다')이 곧 결론이다. 이를 전제로 받으면 순환이고, 규칙에는 '증명되지 않음'을 원자 사실에서 끌어낼 장치가 없다. 귀속을 가리킬 사실(대금 수령)은 없다고 확정된 것이 아니라 추인 부족으로 남았다.
-/

end I1

end VJK.CIT.Disposition.Cases.C2003Du15300
