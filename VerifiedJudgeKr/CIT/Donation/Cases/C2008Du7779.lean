import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 2009-06-23 선고 2008두7779 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-06-23_2008두7779.md` (sha256 `edf4a22a36f98854…`).
문장 대장: `docs/cit25/ledger/2008두7779.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C2008Du7779

namespace I2

/-!
## 쟁점 2008두7779-2 — 보정용

법원의 결론: 처분이 그르다(쟁점 부분)
[s15] 원문: "결국 이 사건 보전금의 지출은 접대비에 해당하지 않는다고 할 것이어서"

**미증명** (rule_gap): 다툼은 보전금이 접대비인가이다. '접대·향응 등의 방식이 아니다'와 '친목 도모라기보다'는 접대비 정의의 부정이어서 받으면 순환이고, 대규모 해지·인출 방지라는 사정을 접대비 부정으로 잇는 조문·법리 규칙이 없다.
-/

end I2

end VJK.CIT.Donation.Cases.C2008Du7779
