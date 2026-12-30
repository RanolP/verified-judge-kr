import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1993-05-11 선고 92다52870 (토지소유권이전등기말소)

원문: precedent-kr `민사/대법원/대법원_1993-05-11_92다52870.md` (sha256 `ac7b67f8cb0660a8…`).
문장 대장: `docs/coown265/ledger/92다52870.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C92Da52870

namespace I1

/-!
## 쟁점 92다52870-1 — hold-out(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s12] 원문: "공유물에 관한 보존행위로서 제3자에 대하여 그 등기 전부의 말소를 구할 수 있다 할 것이므로(당원 1988.2.23. 선고 87다카961 판결 참조), 같은 취지의 원심판결은 정당하고"

**미증명** (vocab_gap): 원고는 공유자가 아니라 공유 명의자들(소외 2, 소외 3)에게 부동산을 명의신탁한 종중이고 수탁자의 말소청구권을 대위행사한다. 대위하여 청구하는 사람은 World의 청구인(공유자)으로 옮길 수 없다. 또 등기가 원인무효라는 판단 구절이 일반 법리 문장에만 있고 이 사건에 관하여는 추정력이 번복되었다고만 했으며, 그 점은 상고이유 제3점으로 다투어졌다. 다른 공유자의 이해와 충돌하지 않는다는 인정도 없다.
-/

end I1

end VJK.Civil.CoOwnership.Cases.C92Da52870
