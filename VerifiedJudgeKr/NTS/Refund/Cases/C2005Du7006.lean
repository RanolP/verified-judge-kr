import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2006-01-26 선고 2005두7006 (경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-01-26_2005두7006.md` (sha256 `1cbf0334291e9238…`).
원심: 서울고등법원 2005-06-02 선고 2004누9472, precedent-kr `세무/하급심/서울고등법원_2005-06-02_2004누9472.md` (sha256 `fa0d910d4dbd649d…`).
제1심: 서울행정법원 2004-04-22 선고 2003구합38976, precedent-kr `세무/하급심/서울행정법원_2004-04-22_2003구합38976.md` (sha256 `2b6742b045931f6f…`).
문장 대장: `docs/nts45/ledger/2005두7006.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2005Du7006

namespace I1

/-!
## 쟁점 2005두7006-1 — 보정용

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s8] 원문: "비록 원고의 이 사건 경정청구가 위 종합소득세에 대한 국세부과권의 제척기간이 경과한 후에 이루어졌다고 하더라도 적법하므로"

이 판결이 스스로 세운 법리로 증명함: after_limitation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "그 후 판결에 의하여 위 저작권의 양도계약이 무효로 확정된 이상" -/
  f1 : w.event = .ruling .judgment
  /-- [s8] 원문: "컴퓨터프로그램의 저작권을 양도한 것 등과 관련하여 종합소득세가 부과되었지만" -/
  f2 : w.taxedDeal = some "저작권 양도계약"
  /-- [s8] 원문: "위 저작권의 양도와 관련하여 분쟁이 생겨 소송으로 다투어지던" -/
  f3 : w.suitDeal = some "저작권 양도계약"
  /-- [s8] 원문: "판결에 의하여 위 저작권의 양도계약이 무효로 확정된" -/
  f4 : w.dealVoided = some true
  /-- [제1심 서울행정법원 2004-04-22 선고 2003구합38976 · b11] 원문: "대법원 2003.4.22. 선고 2003다2390, 2406(병합) 손해배상청구 사건의 판결에서 무효임이 확인되었다"
  상급심에서 파기·배척되지 않음: 원심이 제1심 이유를 인용했고(a13~a15, 고쳐 쓴 것은 제척기간에 관한 (2)항뿐), 상고이유는 제척기간과 후발적 경정청구의 관계만 다투었다(s8). 대법원도 같은 경위를 전제로 수긍했다 -/
  f5 : w.eventDate = some 20030422
  /-- [제1심 서울행정법원 2004-04-22 선고 2003구합38976 · b13] 원문: "이에 원고는 2003. 6. 3, 피고에게"
  상급심에서 파기·배척되지 않음: 원심이 제1심 이유를 인용했고(a13~a15, 고쳐 쓴 것은 제척기간에 관한 (2)항뿐), 상고이유는 제척기간과 후발적 경정청구의 관계만 다투었다(s8). 대법원도 같은 경위를 전제로 수긍했다 -/
  f6 : w.claimDate = some 20030603
  /-- [제1심 서울행정법원 2004-04-22 선고 2003구합38976 · b9] 원문: "피고는 2000.8.10. 원고에게"
  상급심에서 파기·배척되지 않음: 원심이 제1심 이유를 인용했고(a13~a15, 고쳐 쓴 것은 제척기간에 관한 (2)항뿐), 상고이유는 제척기간과 후발적 경정청구의 관계만 다투었다(s8). 대법원도 같은 경위를 전제로 수긍했다 -/
  f7 : w.claimant = .taxpayer
  /-- [제1심 서울행정법원 2004-04-22 선고 2003구합38976 · b9] 원문: "1996년도 귀속 종합소득세 73,028,020원을 결정, 고지하였다"
  상급심에서 파기·배척되지 않음: 원심이 제1심 이유를 인용했고(a13~a15, 고쳐 쓴 것은 제척기간에 관한 (2)항뿐), 상고이유는 제척기간과 후발적 경정청구의 관계만 다투었다(s8). 대법원도 같은 경위를 전제로 수긍했다 -/
  f8 : w.determined = true
  /-- [제1심 서울행정법원 2004-04-22 선고 2003구합38976 · b9] 원문: "1996년도 귀속 종합소득세"
  상급심에서 파기·배척되지 않음: 원심이 제1심 이유를 인용했고(a13~a15, 고쳐 쓴 것은 제척기간에 관한 (2)항뿐), 상고이유는 제척기간과 후발적 경정청구의 관계만 다투었다(s8). 대법원도 같은 경위를 전제로 수긍했다 -/
  f9 : w.taxYear = some 1996
  /-- [s8] 원문: "위 종합소득세부과처분은" -/
  f10 : w.levy = .other

theorem holding (w : World) (hf : Findings w) : SubsequentOk w := by
  refine ⟨Or.inl ⟨hf.f7, Or.inr hf.f8⟩, ?_, ?_, ?_⟩
  · simp only [Ground, hf.f1]
    exact Or.inl ⟨Or.inr ⟨_, hf.f2, hf.f3⟩, Or.inr (Or.inl hf.f4)⟩
  · exact ⟨_, hf.f6, Or.inr ⟨_, hf.f5, by decide⟩⟩
  · exact ⟨by simp [hf.f10], by simp [hf.f10], by simp [hf.f10], Or.inl ⟨1996, hf.f9, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .ruling .judgment
    taxedDeal := some "저작권 양도계약"
    suitDeal := some "저작권 양도계약"
    dealVoided := some true
    eventDate := some 20030422
    claimDate := some 20030603
    determined := true
    taxYear := some 1996 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2005Du7006
