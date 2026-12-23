import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2005-10-07 선고 2003다6774 (손해배상(자))

원문: precedent-kr `민사/대법원/대법원_2005-10-07_2003다6774.md` (sha256 `756643df00a413ed…`).
문장 대장: `docs/tort766/ledger/2003다6774.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2003Da6774

namespace I1

/-!
## 쟁점 2003다6774-1 — 보정용

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s12] 원문: "자동차손해배상 보장법 제33조를 적용하여 원고들의 피고에 대한 이 사건 손해배상청구권이 시효로 소멸되었다고 한 원심의 판단에는 상법 제724조 제2항에 의한 직접청구권과 자동차손해배상 보장법 제9조에 의한 직접청구권의 관계에 관한 법리를 오해한 위법이 있다 하겠다"

**미증명** (court_undetermined): 대법원은 원심이 자동차손해배상 보장법 제33조를 적용한 것이 잘못이고 상법 제724조 제2항의 직접청구권에는 민법 제766조 제1항이 적용된다는 법리만 밝히고 파기환송했다. 안 날, 사고일, 소 제기일을 말하는 문장이 없고 3년 시효의 완성 여부는 판단하지 않았다. 청구의 근거(상법 제724조 제2항의 직접청구권, s12)는 인정되어 있으나 Basis에 이를 옮길 값이 없어 findings로 옮기지 않았다.
-/

end I1

end VJK.Civil.TortLimitation.Cases.C2003Da6774
