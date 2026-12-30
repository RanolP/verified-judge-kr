import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 인천지방법원 1992-10-23 선고 90가합21137 (기계대금반환등)

원문: precedent-kr `민사/하급심/인천지방법원_1992-10-23_90가합21137.md` (sha256 `c03625fdf6238b4b…`).
문장 대장: `docs/sale573/ledger/90가합21137.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C90GaHap21137

namespace I1

/-!
## 쟁점 90가합21137-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s22] 원문: "원고는 담보책임으로서의 계약해제권을 행사할 수 있다 할 것이니, 이와 반대의 전제에서 주장하는 피고의 위 항변은 이유 없다"

**미증명** (no_facts): (1) 권리의 근거가 정해지지 않았다. 법원은 "설사 피고의 주장대로 이 사건 계약의 법률적 성질이 도급이라 하더라도"라고 가정하여 판단했을 뿐 도급이라고 인정하지 않았다. (2) 1년 안의 보수 요구는 "그 무렵부터 여러 차례"(s16), "인도받은 직후부터"(s22)라고만 하고 날짜가 없다. 1년의 말일(1990.1.25.)을 요구일의 끝으로 적으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고는 이 사건 용접기를 제작하여 1989.1.25. 원고에게 납품하였고" -/
  f1 : w.delivered = onDay 19890125
  /-- [s17] 원문: "원고는 1990.7.2.과 같은 해 7.19.의 두차례에 걸쳐서 피고에게 이 사건 용접기를 회수해 갈 것을 요청하였고" -/
  f2 : w.demanded.by_ = some 19900702
  /-- [s18] 원문: "원고의 해제의 의사표시가 기재된 이 사건 소장이 1991.1.5. 피고에게 송달된 사실" -/
  f3 : w.sued.by_ = some 19910105

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivered := onDay 19890125
    demanded := ⟨none, some 19900702⟩
    sued := ⟨none, some 19910105⟩ }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C90GaHap21137
