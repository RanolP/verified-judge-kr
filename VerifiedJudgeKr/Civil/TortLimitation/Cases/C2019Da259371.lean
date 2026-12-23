import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2019-12-13 선고 2019다259371 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2019-12-13_2019다259371.md` (sha256 `dd1be36cb9d50091…`).
문장 대장: `docs/tort766/ledger/2019다259371.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2019Da259371

namespace I1

/-!
## 쟁점 2019다259371-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s16] 원문: "원고는 관련사건 판결이 확정된 때에 비로소 이 사건 화재로 인한 위법한 손해의 발생, 위법한 가해행위의 존재, 가해행위와 손해의 발생 사이에 상당인과관계가 있다는 사실 등 불법행위의 요건사실을 현실적·구체적으로 인식하였다고 볼 여지가 있다"

**미증명** (court_undetermined): 대법원은 원고가 관련사건 제1심판결 선고(2014. 12. 11.) 무렵에 요건사실을 인식했다고 '단정할 수 없고' 관련사건 판결 확정(2016. 4. 15.) 때 비로소 인식했다고 '볼 여지가 있다'고만 하고 파기환송했다(s16, s20). 안 날을 확정하는 판단이 아니어서 knewOn 전제로 받지 않았다. 이 사건 소 제기일을 적은 문장도 없다(s7은 '그로부터 3년이 지나 접수'라는 원심 판단뿐이고 날짜가 없다).
-/

end I1

end VJK.Civil.TortLimitation.Cases.C2019Da259371
