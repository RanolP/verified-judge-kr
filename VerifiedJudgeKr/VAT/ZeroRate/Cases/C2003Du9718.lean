import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 2006-09-08 선고 2003두9718 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-09-08_2003두9718.md` (sha256 `262a9d6b83627c56…`).
문장 대장: `docs/vat21/ledger/2003두9718.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C2003Du9718

namespace I3

/-!
## 쟁점 2003두9718-3 — 보정용

법원의 결론: 영세율을 적용한다(과세관행으로 보호하는 경우 포함)
[s19] 원문: "원심의 이러한 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (rule_gap): 다툼은 배합사료 공급의 영세율 근거가 부가가치세법이 아니라 조세특례제한법 제105조(구 조세감면규제법 제99조)인지다. 그 특례의 요건이 규칙에 없어 영세율 적용을 끌어낼 수 없고, "특례에 의한 영세율 거래"를 전제로 받으면 순환이다.
-/

end I3

end VJK.VAT.ZeroRate.Cases.C2003Du9718
