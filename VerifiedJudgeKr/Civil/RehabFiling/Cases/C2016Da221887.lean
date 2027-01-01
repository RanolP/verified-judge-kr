import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2017-06-29 선고 2016다221887 (가액반환등)

원문: precedent-kr `민사/대법원/대법원_2017-06-29_2016다221887.md` (sha256 `55a8efb4cfd8cfbd…`).
원심: 서울고등법원 2016-05-03 선고 2015나2063464, precedent-kr `민사/하급심/서울고등법원_2016-05-03_2015나2063464.md` (sha256 `6d088d55d4765568…`).
제1심: 서울중앙지방법원 2015-10-28 선고 2015가합17611, precedent-kr `민사/하급심/서울중앙지방법원_2015-10-28_2015가합17611.md` (sha256 `f6014cd280f4c95c…`).
문장 대장: `docs/rehab152/ledger/2016다221887.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2016Da221887

namespace I1

/-!
## 쟁점 2016다221887-1 — 검증용(사후 검증)

법원의 결론: 회생채권(정리채권)이다
[s14] 원문: "수급인인 원고는 이행한 부분에 대한 하도급공사대금 채권을 가지는데 이는 회생채권이므로, 이에 대하여 회생절차에 의하지 않고 직접 이행의 소를 제기하는 것은 부적법하다고 판단하였다"

이 판결이 스스로 세운 법리로 증명함: rescinded_work_pay
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "하도급공사대금 채권" -/
  f1 : w.cause = some .contract
  /-- [s14] 원문: "피고가 이 사건 하도급계약을 미이행쌍무계약으로 해제함에 따라" -/
  f2 : w.trusteeRescinded = some true
  /-- [제1심 서울중앙지방법원 2015-10-28 선고 2015가합17611 · b12] 원문: "원고는 2011. 9. 20. 경남기업과 사이에 한국주택공사가 발주한 경남 진주 혁신도시 개발사업 조성공사 1공구 중 자기마커 설치 및 GIS측량 용역에 관하여"
  상급심에서 파기·배척되지 않음: 제1심이 다툼 없는 사실 등으로 적은 전제사실이고 원심이 민사소송법 제420조로 그대로 인용했다(a10). 상고이유는 제121조 제2항의 해석을 다투었을 뿐 계약일과 개시일은 다투지 않았다. -/
  f3 : w.causeOn = some 20110920
  /-- [제1심 서울중앙지방법원 2015-10-28 선고 2015가합17611 · b16] 원문: "경남기업에 대하여 2015. 4. 7. 서울중앙지방법원 2015회합100070호로 회생절차 개시결정이 내려져"
  상급심에서 파기·배척되지 않음: 제1심이 다툼 없는 사실 등으로 적은 전제사실이고 원심이 민사소송법 제420조로 그대로 인용했다(a10). 상고이유는 제121조 제2항의 해석을 다투었을 뿐 계약일과 개시일은 다투지 않았다. -/
  f4 : w.commence = some 20150407
  /-- [s14] 원문: "수급인인 원고는 이행한 부분에 대한 하도급공사대금 채권을 가지는데" -/
  f5 : w.finishedPart = some true

theorem holding (w : World) (hf : Findings w) : Rehab118 w ∧ ¬ Restitution w := by
  refine ⟨?_, fun h => h.2.2 hf.f5⟩
  simp only [Rehab118, hf.f1, CauseBefore, hf.f3, hf.f4, Before]
  exact Or.inl (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := some .contract
    trusteeRescinded := some true
    causeOn := some 20110920
    commence := some 20150407
    finishedPart := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2016Da221887
