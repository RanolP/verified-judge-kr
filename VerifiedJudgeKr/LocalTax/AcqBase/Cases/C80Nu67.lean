import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1980-05-27 선고 80누67 (등록세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1980-05-27_80누67.md` (sha256 `6b1eb842bbf8a86e…`).
문장 대장: `docs/acq10/ledger/80누67.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C80Nu67

namespace I1

/-!
## 쟁점 80누67-1 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s15] 원문: "구 지방세법 제151조에 의한 추징의 여지가 발생할 수는 없으므로"

**미증명** (no_facts): 판결문에 인정사실 문장이 없다. 취득일, 취득 원인, 추징처분이 과세표준으로 삼은 가액의 종류, 신고가액·시가표준액의 금액이 모두 적혀 있지 않고, 원고가 시가표준액을 과세표준액으로 신고했다는 것도 가정형('신고하여 등록세를 납부하였다면')으로만 나온다. 참조조문의 '구 지방세법(1978.12.6 법 제3154)'는 '제n호로 개정되기 전의 것' 꼴이 아니어서 lawBefore로 옮기지 않았다.
-/

end I1

end VJK.LocalTax.AcqBase.Cases.C80Nu67
