import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1997-06-27 선고 96누19215 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-06-27_96누19215.md` (sha256 `d655922059243155…`).
문장 대장: `docs/cit28/ledger/96누19215.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C96Nu19215

namespace I1

/-!
## 쟁점 96누19215-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s19] 원문: "비업무용 부동산에서 제외된다고 볼 수 없다고 판단한 것은 정당하고"

**미증명** (rule_gap): 비업무용의 본문 요건(주차장업용 토지의 수입금액 비율 미달) 규칙이 없고 수입금액 사실 문장도 없다. 다툼은 주차요금 규제가 "법령에 의한 사용 금지·제한"인지인데, 남는 구절은 "해당된다고 볼 수는 없다"는 결론뿐이라 그대로 받지 않았다.
-/

end I1

namespace I2

/-!
## 쟁점 96누19215-2 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s39] 원문: "같은 취지의 원심판단은 정당하고"

**미증명** (rule_gap): 유지관리비 손금불산입(구 법 제16조 제7호, 영 제30조)의 요건 규칙이 이 영역에 없다.
-/

end I2

end VJK.CIT.Interest.Cases.C96Nu19215
