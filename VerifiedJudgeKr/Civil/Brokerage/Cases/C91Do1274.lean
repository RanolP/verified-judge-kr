import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 1991-07-23 선고 91도1274 (부동산중개업법위반)

원문: precedent-kr `형사/대법원/대법원_1991-07-23_91도1274.md` (sha256 `375adf2325828d3c…`).
문장 대장: `docs/broker33/ledger/91도1274.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C91Do1274

namespace I1

/-!
## 쟁점 91도1274-1 — hold-out(사후 검증)

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s8] 원문: "원심이 피고인의 이 사건 임야매매계약중개행위가 위에서 설시한 바와 같은 중개업으로서의 행위에 해당한다고 볼 증거가 없다 하여 무죄라고 판단한 조치에 수긍이 가고"

**미증명** (no_facts): 순환: 중개를 업으로 했는지가 쟁점인데 법원은 반복·계속성과 영업성이 있다고 볼 증거가 없다고만 했다. 우연히 한 번 했다는 인정(pattern)이 없어, 업으로 하지 않았다는 평가를 전제로 받아야만 결론이 나온다. 어느 벌칙 조항으로 기소되었는지도 적혀 있지 않다
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 임야매매계약중개행위" -/
  f1 : w.object = some .land
  /-- [s8] 원문: "이 사건 임야매매계약중개행위" -/
  f2 : w.dealRole = some .intermediary

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .land
    dealRole := some .intermediary }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C91Do1274
