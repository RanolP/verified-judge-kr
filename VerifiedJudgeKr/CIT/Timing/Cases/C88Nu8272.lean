import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1989-06-27 선고 88누8272 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-06-27_88누8272.md` (sha256 `1b8087ef76e7fd05…`).
원심: 서울고등법원 1988-06-01 선고 87구1212, precedent-kr `세무/하급심/서울고등법원_1988-06-01_87구1212.md` (sha256 `5edd002ead9dc1ec…`).
문장 대장: `docs/cit40/ledger/88누8272.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C88Nu8272

namespace I1

/-!
## 쟁점 88누8272-1 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (no_facts): 대금청산일이 없고, 청산이 등기(1983. 12. 27.)보다 뒤였다는 인정도 없다. 원심 a16의 1984 사업연도 수령은 "수령하였다고 하더라도(이 점을 인정할 증거도 없다)"라는 가정문이다. 등기일이 가장 먼저라는 판단(firstEvent)만 있으면 Upheld가 된다(부분 증명).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 1988-06-01 선고 87구1212 · a8] 원문: "1983사업년도 중에 금340,224,339원의 처분이익을 얻고서도"
  상급심이 수긍함: [s9] "원판결은 옳고" -/
  f1 : w.disp = true
  /-- [원심 서울고등법원 1988-06-01 선고 87구1212 · a8] 원문: "원고 소유의 고정자산인 서울 영등포구 당산동 3가 81 외 2필지 및 그 지상 건물들을"
  상급심이 수긍함: [s9] "원판결은 옳고" -/
  f2 : w.item = Item.asset
  /-- [원심 서울고등법원 1988-06-01 선고 87구1212 · a8] 원문: "1983 9. 1. - 1984. 8. 31. 사업년도"
  상급심이 수긍함: [s9] "원판결은 옳고" -/
  f3 : w.yStart = some 19830901 ∧ w.yEnd = some 19840831
  /-- [원심 서울고등법원 1988-06-01 선고 87구1212 · a16] 원문: "소유권이전등기를 경료하여 준 날이 1983. 12. 27. 인 사실은 당사자 사이에 다툼이 없으므로"
  상급심이 수긍함: [s9] "원판결은 옳고" -/
  f4 : w.registered = some 19831227

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.firstEvent 19831227 → Upheld w := by
  intro h; exact Or.inl ⟨hf.f1, 19831227, Ref.assetFirst 19831227 hf.f2 hf.f4 h ⟨19830901, hf.f3.1, by decide⟩, 19830901, 19840831, hf.f3.1, hf.f3.2, by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := true
    item := Item.asset
    yStart := some 19830901
    yEnd := some 19840831
    registered := some 19831227 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C88Nu8272
