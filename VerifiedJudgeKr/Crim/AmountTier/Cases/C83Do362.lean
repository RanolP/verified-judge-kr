import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 1983-04-12 선고 83도362 (특정범죄가중처벌등에관한법률위반·조세범처벌법위반·식품위생법위반)

원문: precedent-kr `형사/대법원/대법원_1983-04-12_83도362.md` (sha256 `64797aa46cc2585b…`).
문장 대장: `docs/agg3/ledger/83도362.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C83Do362

namespace I1

/-!
## 쟁점 83도362-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s10] 원문: "그 포탈세액은 특정범죄가중처벌등에 관한 법률 제8조 제1항의 년간 포탈세액에 포함된다고 할 것이므로"

**미증명** (rule_conflict): 다툰 점은 1975. 1. 31. 기수인 1974년 12월분 물품세 4,339,356원을 연간 포탈세액에 넣는가이다. 법원은 1974. 2.말부터 1975. 1.말까지를 1년으로 보아 넣었으나, 규칙은 99도3822 전원합의체(이 판결을 저촉되는 범위에서 변경)를 따라 역년으로 나누므로 1974년분은 많아도 18,548,359원이고, 1980. 12. 18. 시행본의 하한 2,000만 원에 못 미친다. 원심이 재판시의 가벼운 법까지 보면 규칙은 법원과 반대로 간다. 또 합계 22,887,715원을 다 넣어도 규칙은 재판시법 제2호(2,000만 원 이상)를 고르는데 원심은 '년간 2,000만원 이상'이라면서 제1호를 적용했다고 적혀 있다. 12월분 말고는 기수일이 적히지 않은 세목이 있어 연간 합계 자체도 규칙으로 계산되지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "특정범죄가중처벌등에 관한 법률 제8조 제1항 제1호" -/
  f1 : w.law = .tax
  /-- [s8] 원문: "조세범처벌법 제9조 제1항 제3호에 해당한다" -/
  f2 : w.base = some .taxEvasion
  /-- [s8] 원문: "물품세 금 4,846,256원을 (나) 1974.7.1부터 같은해 12월말까지의 물품세과세표준액이 금 112,727,738원인데도 관할세무서장에게 금 49,003,950원으로 허위신고하여 동 세무서장으로 하여금 위 허위신고된 과세표준액을 기준으로 금 49,281,553원으로 조사 결정을 하게 하고, 동 결정에 따른 세액만을 납부하여 사위 기타 부정한 행위로서 위 과세표준금액 차액금 63,446,185원에 대한 물품세 금 15,861,546원을 (다) 1974.1.1부터 같은해 6월말까지의 개인영업세 과세표준액이 금 73,301,883원인데도 같은해 7.20 관할세무서장에게 금 12,921,850원으로 허위신고하여 사위 기타 부정한 행위로서 그 과세표준액 차액금 55,380,033원에 대한 1974년 1기분 개인영업세 금 420,974원을 (라) 1974.1.1부터 같은해 6월말까지의 사업소득세 과세표준액이 금 6,950,579원인데도 같은해 8.30 관할세무서장에게 금 1,664,996원으로 허위신고하여 사위 기타 부정한 행위로서 그 과세표준액 차액금 5,190,613원에 대한 1974년도 1기분 사업소득세 금 1,758,939원을, 각 포탈한 사실을 인정하고" -/
  f3 : w.acts = [⟨.cash 4846256, .self, none, none, none⟩, ⟨.cash 11522190, .self, none, none, none⟩, ⟨.cash 4339356, .self, none, none, some (.on 19750131)⟩, ⟨.cash 420974, .self, none, none, none⟩, ⟨.cash 1758939, .self, none, none, none⟩]
  /-- [s8] 원문: "위 포탈한 세액을 합산한 것" -/
  f4 : w.exhaustive = true
  /-- [s10] 원문: "위 1974. 1, 2기분 포탈물품세액" -/
  f5 : w.year = some 1974
  /-- [s10] 원문: "그 납부기한인 1975.1.31이 경과함으로써 기수에 달하였다" -/
  f6 : w.endedOn = some 19750131
  /-- [s4] 원문: "서울고등법원 1983.1.14 선고" -/
  f7 : w.lowerOn = some 19830114

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "각 포탈한 사실을 인정하고" -/
  a1 : w.baseCrime

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    acts := [⟨.cash 4846256, .self, none, none, none⟩, ⟨.cash 11522190, .self, none, none, none⟩, ⟨.cash 4339356, .self, none, none, some (.on 19750131)⟩, ⟨.cash 420974, .self, none, none, none⟩, ⟨.cash 1758939, .self, none, none, none⟩]
    exhaustive := true
    year := some 1974
    endedOn := some 19750131
    lowerOn := some 19830114
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C83Do362
