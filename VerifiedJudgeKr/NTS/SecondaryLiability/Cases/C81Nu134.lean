import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1983-12-13 선고 81누134 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-12-13_81누134.md` (sha256 `8ba5650f8682b598…`).
문장 대장: `docs/nts39/ledger/81누134.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C81Nu134

namespace I1

/-!
## 쟁점 81누134-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s23] 원문: "원심판결중 원고 패소부분을 파기하고, 이 부분 사건을 다시 심리판단케 하기 위하여 원심법원에 환송하며"

**미증명** (court_undetermined): 대법원은 원심이 확정한 사실(건설업면허 양수, 미결공사의 권리·의무 인수, 기술자 고용, 소외 회사 폐업)만으로 포괄적 사업양수인이라고 본 것은 법리오해라고 하여 원고 패소부분을 파기환송했을 뿐, 원고가 사업양수인이 아니라거나 제2차 납세의무가 없다고 스스로 확정하지 않았다. '포괄적으로 승계하지 않았다'(¬ w.comprehensive)를 말하는 구절이 없어 판단 전제로 받을 수 없다.
-/

end I1

end VJK.NTS.SecondaryLiability.Cases.C81Nu134
