import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2000-06-08 선고 2000마1439 (가압류를본압류로전이하는채권압류및추심명령)

원문: precedent-kr `민사/대법원/대법원_2000-06-08_2000마1439.md` (sha256 `d81ff22efc043753…`).
문장 대장: `docs/seiz246/ledger/2000마1439.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2000Ma1439

namespace I1

/-!
## 쟁점 2000마1439-1 — 검증용(사후 검증)

법원의 결론: 2분의 1이 압류금지채권이다
[s7] 원문: "퇴직위로금이나 명예퇴직수당을 민사소송법 제579조 제4호에서 정하는 퇴직금 기타 유사한 급여채권에 해당한다고 한 판단은 정당하고"

**미증명** (vocab_gap): 순환: 다툰 점이 퇴직위로금·명예퇴직수당이 퇴직금과 유사한 급여채권인가이고, kind = severance는 그 결론을 되풀이한다. 퇴직위로금·명예퇴직수당을 사실 그대로 적을 어휘가 없고, 후불적 임금의 성질이 있으면 퇴직금과 유사하다는 법리도 규칙에 없다.
-/

end I1

end VJK.Civil.Seizure.Cases.C2000Ma1439
