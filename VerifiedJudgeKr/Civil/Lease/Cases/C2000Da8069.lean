import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2000-06-09 선고 2000다8069 (건물명도)

원문: precedent-kr `민사/대법원/대법원_2000-06-09_2000다8069.md` (sha256 `91ad7e5b8be5dfb1…`).
문장 대장: `docs/lease3/ledger/2000다8069.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2000Da8069

namespace I1

/-!
## 쟁점 2000다8069-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s11] 원문: "원심이 위와 같은 이유로 피고의 주민등록이 임대차의 공시방법으로 유효하다고 하여 이를 전제로 피고가 임차권으로써 이 사건 건물의 양수인인 원고에게 대항할 수 있다고 판단한 것은, 주택임대차보호법 제3조 소정의 대항요건으로서의 주민등록에 관한 법리를 오해하여 판결에 영향을 미친 위법을 저지른 것이라고 하지 않을 수 없다"

이 판결이 스스로 세운 법리로 증명함: lot_number_wrong
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고의 처 소외 1이 1994. 4. 10. 소외 2로부터 파주시 (주소 1 생략) 임야 397㎡ 지상에 건축되어 있는 이 사건 건물을 임대차보증금 1,800만 원, 임대차기간 1년으로 정하여 임차하여" -/
  f1 : w.leased = true
  /-- [s8] 원문: "임대차보증금 1,800만 원" -/
  f2 : w.deposit = some 18000000
  /-- [s8] 원문: "피고가 1994. 4. 23. 주민등록 전입신고를 하면서 이 사건 건물의 실제 지번 중 '산'자의 기재를 누락하여 파주시 (주소 2 생략)으로 주민등록이 등재되었는데" -/
  f3 : w.registered = some 19940423
  /-- [s10] 원문: "이 사건 건물의 양수인인 원고" -/
  f4 : w.rival = .transferee
  /-- [s8] 원문: "1997. 7. 30. 자신의 명의로 소유권이전등기를 경료한 사실" -/
  f5 : w.rivalDate = some 19970730
  /-- [s10] 원문: "이 사건 건물의 실제 지번인 '파주시 (주소 1 생략)'이나 등기부상 지번인 '파주시 (주소 4 생략)'과 일치하지 아니한 '파주시 (주소 2 생략)'에 등재된 피고의 주민등록" -/
  f6 : w.lotEntry = some .neither
  /-- [s8] 원문: "피고가 1994. 4. 23. 주민등록 전입신고를 하면서 이 사건 건물의 실제 지번 중 '산'자의 기재를 누락하여 파주시 (주소 2 생략)으로 주민등록이 등재되었는데" -/
  f7 : w.lotAsReported = true

theorem holding (w : World) (hf : Findings w) : OppBarred w := by
  exact Or.inr (Or.inr (Or.inr (Or.inr ⟨19970730, by simp [refDate, hf.f4, hf.f5], Or.inr (Or.inl ⟨hf.f6, hf.f7⟩)⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 18000000
    registered := some 19940423
    rival := .transferee
    rivalDate := some 19970730
    lotEntry := some .neither
    lotAsReported := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2000Da8069
