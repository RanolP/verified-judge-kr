import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2008-02-14 선고 2006다82601 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2008-02-14_2006다82601.md` (sha256 `7ee70c4a643fdf6d…`).
문장 대장: `docs/tort766/ledger/2006다82601.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2006Da82601

namespace I1

/-!
## 쟁점 2006다82601-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s20] 원문: "원고의 이 사건 손해배상채권의 시효기간이 10년이라고 한 원심의 판단은 위 법리에 따른 것이어서 정당하고"

**미증명** (no_facts): 목표는 ¬ ShortLapsed w(상법 제401조 책임에는 민법 제766조 제1항이 적용되지 않는다)이고 not_short_of_basis로 증명하려면 w.basis = .directorThirdParty가 필요하다. 그런데 판결문에는 이 사건 청구가 상법 제401조에 기한 것이라고 인정하는 문장이 없다. s19는 일반 법리이고, s20은 원심 판단이 '위 법리에 따른 것'이라고만 한다. 피고 2·3·4가 이사로 재임했다는 사실(s14)만으로는 청구의 근거를 옮길 수 없다. 권리행사일·안 날에 관한 구절도 없다.
-/

end I1

end VJK.Civil.TortLimitation.Cases.C2006Da82601
