import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2001-03-13 선고 2000도4880 (특정범죄가중처벌등에관한법률위반(조세))

원문: precedent-kr `형사/대법원/대법원_2001-03-13_2000도4880.md` (sha256 `f4af7860ecf62d3f…`).
문장 대장: `docs/agg3/ledger/2000도4880.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2000Do4880

namespace I1

/-!
## 쟁점 2000도4880-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s10] 원문: "1997년도에 저질러진 1996사업연도의 소득에 대한 법인세포탈행위와 1997년도 1기분 부가가치세포탈행위는 포괄하여 특정범죄가중처벌등에관한법률 제8조 제1항 제1호 위반의 1죄가 되고"

이 판결이 스스로 세운 법리로 증명함: annual_sum
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "특정범죄가중처벌등에관한법률 제8조 제1항 제1호 위반" -/
  f1 : w.law = .tax
  /-- [s7] 원문: "법인세 1,070,503,770원을 포탈하고" -/
  f2 : w.base = some .taxEvasion
  /-- [s7] 원문: "① 1996. 8. 1.부터 1996. 12. 31.까지 위 회사가 운영하는 학원에서 학원수강료 등을 받은 다음, 1997년 3월 관할세무서장에게 위 회사의 1996사업연도의 소득에 대한 법인세 과세표준과 세액을 신고할 때 그 사실을 세무관계장부에 기재하지 아니하고 누락시키는 부정한 방법으로 수입금액 3,850,930,559원을 누락시키고, 1997. 3. 31. 그 납부기한이 경과함으로써 위 수입금액에 대한 법인세 1,070,503,770원을 포탈하고, ② 1997. 1. 1.부터 1997. 12. 31.까지 위 학원에서 학원수강료 등을 받은 다음, 1998년 3월 관할세무서장에게 위 회사의 1997사업연도의 소득에 대한 법인세 과세표준과 세액을 신고할 때 위와 같은 부정한 방법으로 10,735,468,116원의 수입금액을 누락시키고, 1998. 3. 31. 그 납부기한이 경과함으로써 위 수입금액에 대한 법인세 2,928,526,627원을 포탈하고, ③ 1997. 1. 1.부터 1997. 6. 30.까지 위 학원에서 부가가치세 과세대상인 사진첩제작비를 받은 다음, 1997년 7월 관할세무서장에게 위 회사의 1997년도 1기분 부가가치세 확정신고를 할 때 위와 같은 부정한 방법으로 위 매출금의 공급가액 979,248,853원을 누락시키고, 1997. 7. 25. 그 납부기한이 경과함으로써 위 매출금액에 대한 부가가치세 97,924,885원을 포탈하고, ④ 1997. 7. 1.부터 1997. 12. 31.까지 위 학원에서 부가가치세 과세대상인 사진첩제작비를 받은 다음, 1998년 1월 관할세무서장에게 위 회사의 1997년도 2기분 부가가치세 확정신고를 할 때 위와 같은 부정한 방법으로 위 매출금의 공급가액 1,785,195,599원을 누락시키고, 1998. 1. 25. 그 납부기한이 경과함으로써 위 매출금액에 대한 부가가치세 178,519,559원" -/
  f3 : w.acts = [⟨.cash 1070503770, .self, none, none, some (.on 19970331)⟩, ⟨.cash 2928526627, .self, none, none, some (.on 19980331)⟩, ⟨.cash 97924885, .self, none, none, some (.on 19970725)⟩, ⟨.cash 178519559, .self, none, none, some (.on 19980125)⟩]
  /-- [s7] 원문: "이 사건 공소사실을 전부 유죄로 인정한 것" -/
  f4 : w.exhaustive = true
  /-- [s10] 원문: "1997년도에 저질러진" -/
  f5 : w.year = some 1997
  /-- [s7] 원문: "1997. 7. 25. 그 납부기한이 경과함으로써" -/
  f6 : w.endedOn = some 19970725
  /-- [s4] 원문: "서울고법 2000. 10. 10. 선고" -/
  f7 : w.lowerOn = some 20001010
  /-- [s7] 원문: "피고인은 공소외 주식회사의 실질적 경영자로서" -/
  f8 : w.outsider = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "이 사건 공소사실을 전부 유죄로 인정한 것은 옳고" -/
  a1 : w.baseCrime

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Aggravated w 1 := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 1168428655, ⟨1, 500000000, 2, 5⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨by rw [hf.f8]; decide, 1997, hf.f5, by rw [hf.f3]; decide, by decide⟩
  · simp only [Applies, hf.f1, hf.f6, hf.f7]
    exact ⟨by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    acts := [⟨.cash 1070503770, .self, none, none, some (.on 19970331)⟩, ⟨.cash 2928526627, .self, none, none, some (.on 19980331)⟩, ⟨.cash 97924885, .self, none, none, some (.on 19970725)⟩, ⟨.cash 178519559, .self, none, none, some (.on 19980125)⟩]
    exhaustive := true
    year := some 1997
    endedOn := some 19970725
    lowerOn := some 20001010
    baseCrime := True
    outsider := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2000도4880-2 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s10] 원문: "1998년도에 저질러진 1997사업연도의 소득에 대한 법인세포탈행위와 1997년도 2기분 부가가치세포탈행위는 포괄하여 같은 호 위반의 1죄가 되며"

이 판결이 스스로 세운 법리로 증명함: annual_sum
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "특정범죄가중처벌등에관한법률 제8조 제1항 제1호 위반" -/
  f1 : w.law = .tax
  /-- [s7] 원문: "법인세 2,928,526,627원을 포탈하고" -/
  f2 : w.base = some .taxEvasion
  /-- [s7] 원문: "① 1996. 8. 1.부터 1996. 12. 31.까지 위 회사가 운영하는 학원에서 학원수강료 등을 받은 다음, 1997년 3월 관할세무서장에게 위 회사의 1996사업연도의 소득에 대한 법인세 과세표준과 세액을 신고할 때 그 사실을 세무관계장부에 기재하지 아니하고 누락시키는 부정한 방법으로 수입금액 3,850,930,559원을 누락시키고, 1997. 3. 31. 그 납부기한이 경과함으로써 위 수입금액에 대한 법인세 1,070,503,770원을 포탈하고, ② 1997. 1. 1.부터 1997. 12. 31.까지 위 학원에서 학원수강료 등을 받은 다음, 1998년 3월 관할세무서장에게 위 회사의 1997사업연도의 소득에 대한 법인세 과세표준과 세액을 신고할 때 위와 같은 부정한 방법으로 10,735,468,116원의 수입금액을 누락시키고, 1998. 3. 31. 그 납부기한이 경과함으로써 위 수입금액에 대한 법인세 2,928,526,627원을 포탈하고, ③ 1997. 1. 1.부터 1997. 6. 30.까지 위 학원에서 부가가치세 과세대상인 사진첩제작비를 받은 다음, 1997년 7월 관할세무서장에게 위 회사의 1997년도 1기분 부가가치세 확정신고를 할 때 위와 같은 부정한 방법으로 위 매출금의 공급가액 979,248,853원을 누락시키고, 1997. 7. 25. 그 납부기한이 경과함으로써 위 매출금액에 대한 부가가치세 97,924,885원을 포탈하고, ④ 1997. 7. 1.부터 1997. 12. 31.까지 위 학원에서 부가가치세 과세대상인 사진첩제작비를 받은 다음, 1998년 1월 관할세무서장에게 위 회사의 1997년도 2기분 부가가치세 확정신고를 할 때 위와 같은 부정한 방법으로 위 매출금의 공급가액 1,785,195,599원을 누락시키고, 1998. 1. 25. 그 납부기한이 경과함으로써 위 매출금액에 대한 부가가치세 178,519,559원" -/
  f3 : w.acts = [⟨.cash 1070503770, .self, none, none, some (.on 19970331)⟩, ⟨.cash 2928526627, .self, none, none, some (.on 19980331)⟩, ⟨.cash 97924885, .self, none, none, some (.on 19970725)⟩, ⟨.cash 178519559, .self, none, none, some (.on 19980125)⟩]
  /-- [s7] 원문: "이 사건 공소사실을 전부 유죄로 인정한 것" -/
  f4 : w.exhaustive = true
  /-- [s10] 원문: "1998년도에 저질러진" -/
  f5 : w.year = some 1998
  /-- [s7] 원문: "1998. 3. 31. 그 납부기한이 경과함으로써" -/
  f6 : w.endedOn = some 19980331
  /-- [s4] 원문: "서울고법 2000. 10. 10. 선고" -/
  f7 : w.lowerOn = some 20001010
  /-- [s7] 원문: "피고인은 공소외 주식회사의 실질적 경영자로서" -/
  f8 : w.outsider = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "이 사건 공소사실을 전부 유죄로 인정한 것은 옳고" -/
  a1 : w.baseCrime

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Aggravated w 1 := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 3107046186, ⟨1, 500000000, 2, 5⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨by rw [hf.f8]; decide, 1998, hf.f5, by rw [hf.f3]; decide, by decide⟩
  · simp only [Applies, hf.f1, hf.f6, hf.f7]
    exact ⟨by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    acts := [⟨.cash 1070503770, .self, none, none, some (.on 19970331)⟩, ⟨.cash 2928526627, .self, none, none, some (.on 19980331)⟩, ⟨.cash 97924885, .self, none, none, some (.on 19970725)⟩, ⟨.cash 178519559, .self, none, none, some (.on 19980125)⟩]
    exhaustive := true
    year := some 1998
    endedOn := some 19980331
    lowerOn := some 20001010
    baseCrime := True
    outsider := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C2000Do4880
