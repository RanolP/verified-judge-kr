import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2010-12-16 선고 2010도5986 (대통령긴급조치위반·반공법위반)

원문: precedent-kr `형사/대법원/대법원_2010-12-16_2010도5986.md` (sha256 `2bf557bf0923919e…`).
문장 대장: `docs/jeop326/ledger/2010도5986.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2010Do5986

namespace I1

/-!
## 쟁점 2010도5986-1 — 보정용

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s52] 원문: "‘피고사건이 범죄로 되지 아니한 때’에 해당하므로 모두 무죄를 선고하였어야 할 것이다"

**미증명** (other): 순환: 필요한 w.lawChange = some .void는 피고인이 상고이유로 다투고 이 법원이 원심과 달리 판단한 점(긴급조치 제1호의 위헌·무효, [s47]·[s48])에 대한 결론이다. 위헌·무효를 사실에서 끌어내는 규칙은 없다. 원심이 인정한 해제·실효만으로는 규칙이 면소가 아니라고 하지 않는다.
-/

end I1

end VJK.Crim.FinalJudgment.Cases.C2010Do5986
