import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2020-04-09 선고 2017도9459 (저작권법위반·업무방해)

원문: precedent-kr `형사/대법원/대법원_2020-04-09_2017도9459.md` (sha256 `de67dd0361b472bf…`).
문장 대장: `docs/copyright/ledger/2017도9459.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2017Do9459

namespace I1

/-!
## 쟁점 2017도9459-1 — 검증용(사후 검증)

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s12] 원문: "저작물의 창작성 및 공동저작자에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 원심의 무죄 근거가 판결문에 없다. 빠진 사실: 대상 저작물의 어느 표현에 누가 기여했는지, 공소사실에 적힌 표시·공표 행위의 내용.
-/

end I1

namespace I2

/-!
## 쟁점 2017도9459-2 — 검증용(사후 검증)

법원의 결론: 저작자 허위표시 공표죄 성립
[s19] 원문: "법리를 오해한 잘못이 없다"

**미증명** (no_facts): 유죄로 본 원심의 사실이 "판시와 같은 이유"로만 적혀 있다. 빠진 사실: 저작자 아닌 사람을 저작자로 표시하였다는 점, 그 표시를 한 저작물의 공표(발행) 사실. 이전 공표는 영향이 없다는 법리(s17)만 있다.
-/

end I2

end VJK.Copyright.Ledger.Cases.C2017Do9459
