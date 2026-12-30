import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 1991-03-12 선고 90누2833 (중가산금부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-03-12_90누2833.md` (sha256 `3cf6f1d7cdac7791…`).
문장 대장: `docs/rehab152/ledger/90누2833.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C90Nu2833

namespace I1

/-!
## 쟁점 90누2833-1 — 검증용(사후 검증)

법원의 결론: 이 쟁점의 결론을 내지 않았다

**미증명** (court_undetermined): 이 판결은 조세채권이 정리채권인지 공익채권인지, 실권되었는지를 다투어 정하지 않았다. 공익채권임을 전제로("공익채권인 이 사건 각 조세", s11) 정리계획에서 과세관청의 동의를 얻어 납부기한을 연장했으면 중가산금을 징수할 수 없다고 판단했다. 그 쟁점(징수유예와 가산금)은 규칙과 목표에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "회사정리법에 의한 회사정리절차개시결정을 받고" -/
  f1 : w.act = .cra
  /-- [s7] 원문: "1980.12.11. 서울지방법원 동부지원으로부터 회사정리법에 의한 회사정리절차개시결정을 받고" -/
  f2 : w.commence = some 19801211
  /-- [s7] 원문: "1981.12.14. 정리계획이 인가되어" -/
  f3 : w.confirmed = some true
  /-- [s7] 원문: "법인세, 부가가치세, 이자소득세, 갑근세, 배당소득세 및 이에 따른 방위세 등 20개 세목" -/
  f4 : w.tax = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .cra
    commence := some 19801211
    confirmed := some true
    tax := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C90Nu2833
