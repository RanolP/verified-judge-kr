import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2006-12-22 선고 2004다63354 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2006-12-22_2004다63354.md` (sha256 `d3847a9e9decc6cb…`).
문장 대장: `docs/tort766/ledger/2004다63354.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2004Da63354

namespace I1

/-!
## 쟁점 2004다63354-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s19] 원문: "원심이 민법 제766조 제1항의 단기소멸시효가 적용되어야 한다는 피고들의 항변을 배척한 조치는 위와 같은 법리에 따른 것으로서 정당하고"

**미증명** (no_facts): 목표 ¬ ShortLapsed w는 청구의 근거가 불법행위가 아니라는 사실(w.basis = .directorThirdParty)에서 나오는데, 판결문에는 이 사건 청구가 상법 제401조에 기한 것이라고 인정하는 문장이 없다. 상법 제401조를 말하는 것은 법령(s17)·법리(s18) 문장과 참조조문뿐이고, s19는 단기시효 항변을 배척한 원심이 정당하다는 결론만 말한다. 소 제기일, 안 날을 말하는 문장도 없다.
-/

end I1

end VJK.Civil.TortLimitation.Cases.C2004Da63354
