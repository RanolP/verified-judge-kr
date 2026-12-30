import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2016-03-10 선고 2013두3160 (단체협약시정명령취소[단체협약 시정명령 사건])

원문: precedent-kr `일반행정/대법원/대법원_2016-03-10_2013두3160.md` (sha256 `92e4bfa7ab0b0c81…`).
문장 대장: `docs/cba32/ledger/2013두3160.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2013Du3160

namespace I1

/-!
## 쟁점 2013두3160-1 — 보정용

법원의 결론: 결론을 내지 않았거나(심리 미진 파기환송 등) 이 영역의 다른 결론이다
[s17] 원문: "강행규정인 노동조합법 제32조 제3항 단서에 위반된다고 판단한 것은 정당하고"

**미증명** (rule_gap): 법원은 단체협약 해지권 제한 조항이 강행규정(제32조 제3항 단서)에 위반된다고 결론을 냈다. 그러나 이 결론(조항의 위법·시정명령의 적법)을 말하는 목표가 rules.json에 없고, 해지권 제한 약정을 담는 World 필드도 없다. 특정한 날의 효력이나 실효를 판단한 판결이 아니어서 inForce·lapsed로도 옮길 수 없다. court_conclusion의 undetermined는 법원이 미뤘다는 뜻이 아니라 이 영역의 다른 결론이라는 뜻이다.
-/

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2013Du3160
