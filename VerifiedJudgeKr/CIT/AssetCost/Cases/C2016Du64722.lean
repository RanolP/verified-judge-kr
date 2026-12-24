import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2017-07-11 선고 2016두64722 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-07-11_2016두64722.md` (sha256 `5e0034e61b28ae7a…`).
원심: 서울고등법원 2016-11-29 선고 2016누48586, precedent-kr `세무/하급심/서울고등법원_2016-11-29_2016누48586.md` (sha256 `d46e307209ca662c…`).
제1심: 서울행정법원 2016-05-19 선고 2015구합70980, precedent-kr `세무/하급심/서울행정법원_2016-05-19_2015구합70980.md` (sha256 `caa2b4f295be4fcc…`).
문장 대장: `docs/cit41/ledger/2016두64722.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2016Du64722

namespace I1

/-!
## 쟁점 2016두64722-1 — 검증용(사후 검증)

법원의 결론: 과세처분(처분이 쓴 취득가액·익금 산정)이 적법하다
[s22] 원문: "원심의 이러한 판단은 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 서울행정법원 2016-05-19 선고 2015구합70980 · b10] 원문: "1992. 12. 9. 매수하여"
  상급심에서 파기·배척되지 않음: 제1심 처분의 경위의 다툼 없는 사실(b15). 원심이 인용했고(a11) 상고이유는 매수 사실과 날짜를 다투지 않았다. -/
  f1 : w.method = .purchase
  /-- [제1심 서울행정법원 2016-05-19 선고 2015구합70980 · b10] 원문: "1992. 12. 9. 매수하여"
  상급심에서 파기·배척되지 않음: 제1심 처분의 경위의 다툼 없는 사실(b15). 원심이 인용했고(a11) 상고이유는 매수 사실과 날짜를 다투지 않았다. -/
  f2 : w.acqDate = some 19921209

theorem holding (w : World) (hf : Findings w) : RevaluationIgnored w := by
  exact fun _ => by simp [basis, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .purchase
    acqDate := some 19921209 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.AssetCost.Cases.C2016Du64722
