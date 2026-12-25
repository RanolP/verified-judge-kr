import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2012-01-27 선고 2010다50250 (손해배상(기)등)

원문: precedent-kr `민사/대법원/대법원_2012-01-27_2010다50250.md` (sha256 `171c56d3c0834aaa…`).
문장 대장: `docs/copyright/ledger/2010다50250.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2010Da50250

namespace I1

/-!
## 쟁점 2010다50250-1 — 보정용

법원의 결론: 결론 없음
[s44] 원문: "필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 저작권(개작권)이 고객사에 양도되지 않았다는 점까지만 판단하였다. 새 창작성 부가 여부에 따른 복제권·개작권 침해는 환송심 판단 사항이다.
-/

end I1

namespace I2

/-!
## 쟁점 2010다50250-2 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s60] 원문: "원심의 위와 같은 사실인정과 판단은 정당하다"

**미증명** (no_facts): 다툼은 원고 프로그램의 창작성과 피고 프로그램의 실질적 유사성이다. 유사도 99.78% 감정 사실은 있으나 비율에서 실질적 유사성을 끌어내는 일반 법리가 판결문에 없고 유사성 판단 자체는 받지 않는다. 빠진 사실: 두 프로그램의 일치 부분이 창작적 표현인지, 공통 라이브러리·기능상 제약 부분인지.
-/

end I2

end VJK.Copyright.Ledger.Cases.C2010Da50250
