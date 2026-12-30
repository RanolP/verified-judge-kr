import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 2017-03-09 선고 2016두60577 (이행강제금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2017-03-09_2016두60577.md` (sha256 `51e4516b364c262c…`).
문장 대장: `docs/admappeal27/ledger/2016두60577.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C2016Du60577

namespace I1

/-!
## 쟁점 2016두60577-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s20] 원문: "원고가 위 각 처분의 처분서의 내용을 알 수 있는 상태에 있었는지 여부를 기초로 위 각 처분의 효력이 발생하였는지를 판단한 다음"

**미증명** (court_undetermined): 대법원은 제2처분과 제3처분의 처분서가 도달했는지 단정하지 않고 심리 미진으로 파기환송했다. 두 처분서를 등기로 주소지에 보냈다는 것은 피고의 주장으로만 나오므로 인정사실로 옮기지 않았다.
-/

end I1

end VJK.Admin.AppealPeriod.Cases.C2016Du60577
