import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 1990-06-26 선고 88다카4499 (배당이의)

원문: precedent-kr `민사/대법원/대법원_1990-06-26_88다카4499.md` (sha256 `fcad1eec813f5bcf…`).
문장 대장: `docs/guar428/ledger/88다카4499.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C88DaKa4499

namespace I1

/-!
## 쟁점 88다카4499-1 — 검증용(사후 검증)

법원의 결론: 주채무의 감소가 보증채무에 미치지 않는다
[s11] 원문: "이 사건 근저당권의 피담보채무에 포함된다고 본 조치는 정당하고"

**미증명** (no_facts): 정리계획이 인가되어 주채무가 감면·변경되었다는 사실을 말하는 구절이 없다. "회사정리절차개시 후의 이자"라는 말만 있고, 정리계획에 의한 수액·변제기의 변경은 일반 법리로만 나온다. 그래서 w.cut = .reorgPlan을 전제로 둘 수 없다.
-/

end I1

end VJK.Civil.Guarantee.Cases.C88DaKa4499
