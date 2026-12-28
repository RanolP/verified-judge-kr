import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 1991-11-26 선고 91후240 (의장등록무효)

원문: precedent-kr `특허/대법원/대법원_1991-11-26_91후240.md` (sha256 `e3862a3f90fe6f1d…`).
문장 대장: `docs/design33/ledger/91후240.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C91Hu240

namespace I1

/-!
## 쟁점 91후240-1 — hold-out(사후 검증)

법원의 결론: 무효심판을 청구할 이해관계가 있다
[s10] 원문: "심결 당시까지는 이와 같은 자료가 제출된 바 없음이 기록상 명백하므로 소론 주장은 받아 들일 수가 없다"

**미증명** (no_facts): 청구인이 같은 종류의 물품을 제조·판매한다거나 권리의 대항을 받았다는 인정이 판결문에 없어 이해관계(Interested)가 서지 않는다. 또 법원이 든 이유인 '이해관계는 심결 당시 자료를 기준으로 판단한다'는 법리와 의장권 일부 이전(공유) 사정은 규칙에 없다.
-/

end I1

end VJK.Design.Cases.C91Hu240
