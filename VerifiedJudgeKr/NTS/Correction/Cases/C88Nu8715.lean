import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 1989-06-13 선고 88누8715 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-06-13_88누8715.md` (sha256 `816944bfb7836786…`).
문장 대장: `docs/nts22/ledger/88누8715.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C88Nu8715

namespace I1

/-!
## 쟁점 88누8715-1 — hold-out(사후 검증)

법원의 결론: 납세자의 주장을 배척한다
[s8] 원문: "그로 인하여 이미 발생한 국가의 조세채권에는 아무런 영향을 줄 수 없다고 판단한 것은 정당하고"

**미증명** (no_facts): 이 판결문에는 증여계약이 합의해제된 사실과 그 날이 없다(s8은 "합의해제하였다 하더라도"라는 가정 형태다). 빠진 사실: 합의해제일. 취득일 1983. 12. 31.은 s10에 있다. 같은 사건의 앞선 판결(87누607)의 사실은 옮겨 오지 않았다. 수긍된 원심 판단(s8)은 이 쟁점의 결론 그 자체라 전제로 받지 않는다.
-/

end I1

end VJK.NTS.Correction.Cases.C88Nu8715
