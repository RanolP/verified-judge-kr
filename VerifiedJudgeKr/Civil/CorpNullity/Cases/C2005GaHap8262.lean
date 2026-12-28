import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 서울서부지방법원 2006-06-29 선고 2005가합8262 (자기주식장외거래무효확인)

원문: precedent-kr `민사/하급심/서울서부지방법원_2006-06-29_2005가합8262.md` (sha256 `31f3275878984ad7…`).
문장 대장: `docs/corpnull429/ledger/2005가합8262.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2005GaHap8262

namespace I1

/-!
## 쟁점 2005가합8262-1 — hold-out(사후 검증)

법원의 결론: 원고적격이 있다
[s90] 원문: "원고는 피고 대림통상의 자기주식 처분행위에 대하여 그 유·무효를 다툴 직접적이고 구체적인 법률상 이해관계를 가진다고 할 것이어서, 피고들의 위 항변은 이유 없다"

**미증명** (vocab_gap): 다투는 행위가 회사의 자기주식 처분(매매계약)이고, 소도 무효의 소가 아니라 매매계약의 무효확인이다. Act와 Form에 옮길 값이 없다. 주주의 지위에 중대한 영향이 있고 다른 구제방법이 없으면 주주도 다툴 수 있다는 법리도 Standing에 없다.
-/

end I1

namespace I2

/-!
## 쟁점 2005가합8262-2 — hold-out(사후 검증)

법원의 결론: 무효사유가 있다(본안)
[s114] 원문: "이 사건 주식매매계약은 무효라고 할 것이다"

**미증명** (vocab_gap): 자기주식 처분은 Act에 없다(신주·사채의 발행이나 행사, 합병, 분할이 아니다). 법원은 신주발행무효의 법리를 자기주식 처분에도 끌어 썼으나 규칙은 그 유추를 담고 있지 않다. 넣더라도 묵과할 수 없는 정도라는 평가(gross)는 다툰 점이라 순환이다.
-/

end I2

end VJK.Civil.CorpNullity.Cases.C2005GaHap8262
