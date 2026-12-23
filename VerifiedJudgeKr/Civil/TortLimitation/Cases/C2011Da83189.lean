import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2012-03-29 선고 2011다83189 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2012-03-29_2011다83189.md` (sha256 `9b16b9334a99519d…`).
문장 대장: `docs/tort766/ledger/2011다83189.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2011Da83189

namespace I1

/-!
## 쟁점 2011다83189-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s11] 원문: "원심의 위와 같은 조치는 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 판결문에는 '원고들이 이 사건 각 다세대주택의 소유권을 취득할 당시 이미 소외인이 가해자라는 사실을 알았다고 보기는 어렵다'는 원심 판단을 수긍한 문장(s10·s11)만 있다. 소유권 취득일, 소 제기일 등 날짜가 하나도 없어 w.claimDate도, 안 날의 하한(∀ k, w.knewOn k → … ≤ k)도 옮길 수 없다. 청구원인을 말하는 인정사실 문장도 없다(사용자책임은 법리 문장 s9에만 나온다).
-/

end I1

end VJK.Civil.TortLimitation.Cases.C2011Da83189
