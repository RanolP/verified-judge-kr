import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2018-04-26 선고 2017도21429 (특정범죄가중처벌등에관한법률위반(허위세금계산서교부등)［피고인1에대한일부인정된죄명및택일적죄명,피고인2에대한택일적죄명:특정범죄가중처벌등에관한법률위반(조세)］·횡령)

원문: precedent-kr `형사/대법원/대법원_2018-04-26_2017도21429.md` (sha256 `0c3ee179369dcf74…`).
문장 대장: `docs/agg3/ledger/2017도21429.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2017Do21429

namespace I1

/-!
## 쟁점 2017도21429-1 — 검증용(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s10] 원문: "위 두 범행은 포괄하여 1개의 이 사건 법률조항 위반죄를 구성한다고 판단한 뒤"

**미증명** (no_facts): 판결문이 각 부가가치세의 포탈세액과 적용한 호를 적지 않았다. 행위의 날짜와 연도는 있으나 액수가 없어 AmountIs가 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "특정범죄 가중처벌 등에 관한 법률 위반(조세)의 점" -/
  f1 : w.law = .tax
  /-- [s10] 원문: "2012년 2기와 2013년 1기 각 부가가치세를 포탈한 부분" -/
  f2 : w.base = some .taxEvasion
  /-- [s10] 원문: "2013. 1. 25. 및 2013. 7. 25." -/
  f3 : w.multi = some true
  /-- [s10] 원문: "모두 2013년으로서" -/
  f4 : w.year = some 2013
  /-- [s10] 원문: "이 부분 공소사실 범행이 이루어진 날(2013. 1. 25. 및 2013. 7. 25.)" -/
  f5 : w.startedOn = some 20130125
  /-- [s10] 원문: "이 사건 확정판결 범행이 이루어진 날(2013. 7. 25.)" -/
  f6 : w.endedOn = some 20130725
  /-- [s4] 원문: "서울고법 2017. 12. 7. 선고" -/
  f7 : w.lowerOn = some 20171207

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w := by
  simp [Covered, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    multi := some true
    year := some 2013
    startedOn := some 20130125
    endedOn := some 20130725
    lowerOn := some 20171207 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2017Do21429
