import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 1974-10-26 선고 74마440 (경매개시결정에대한이의)

원문: precedent-kr `민사/대법원/대법원_1974-10-26_74마440.md` (sha256 `6855e4e5a2ae0d77…`).
문장 대장: `docs/mort360/ledger/74마440.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C74Ma440

namespace I1

/-!
## 쟁점 74마440-1 — hold-out(사후 검증)

법원의 결론: 제364조의 제3취득자로서 소멸을 청구할 지위가 있다
[s7] 원문: "재항고인은 그 소유권을 취득한 제3자로서 본건 저당권자에게 대하여 담보된 채권을 변제하고 저당권의 소멸을 청구할 수 있는 자라 할 것이며"

**미증명** (vocab_gap): 순환. 다툰 점은 압류 효력이 생긴 뒤에 소유권을 취득한 사람도 제364조의 제3취득자인가인데, 어휘에는 취득이 압류 뒤라는 사실을 담을 필드가 없고 party = acquirer가 곧 그 지위의 판단이라 전제로 받으면 순환이다. 채무를 인수하지 않았다는(debtAssumed) 인정사실 구절도 없다.
-/

end I1

end VJK.Civil.Mortgage.Cases.C74Ma440
