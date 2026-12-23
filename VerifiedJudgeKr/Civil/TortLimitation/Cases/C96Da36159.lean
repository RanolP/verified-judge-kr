import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1997-02-14 선고 96다36159 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1997-02-14_96다36159.md` (sha256 `8000bdc99644334f…`).
문장 대장: `docs/tort766/ledger/96다36159.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C96Da36159

namespace I2

/-!
## 쟁점 96다36159-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s14] 원문: "위와 같은 판단을 한 원심의 조처는 정당하고"

**미증명** (no_facts): 법원은 원고가 대법원에서 소극적 권리범위확인심판·등록무효심판이 확정된 때에 비로소 불법행위를 알았고 그날부터 단기시효가 진행한다고 했다(s13). 그러나 판결문에는 그 심판이 확정된 날도, 소 제기일도 없다. 날짜가 없어 knewOn에 관한 판단을 명제로 옮길 수 없고(World에 심판 확정일을 담는 필드도 없다) claimDate도 없어 ¬ ShortLapsed w를 끌어낼 수 없다.
-/

end I2

end VJK.Civil.TortLimitation.Cases.C96Da36159
