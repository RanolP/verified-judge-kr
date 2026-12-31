import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2010-01-28 선고 2009다3920 (주주총회결의부존재확인)

원문: precedent-kr `민사/대법원/대법원_2010-01-28_2009다3920.md` (sha256 `184386ee44d6325f…`).
원심: 서울고등법원 2008-11-28 선고 2008나23608, precedent-kr `민사/하급심/서울고등법원_2008-11-28_2008나23608.md` (sha256 `b307e48abf800f9b…`).
제1심: 수원지방법원 2008-01-18 선고 2007가합18730, precedent-kr `민사/하급심/수원지방법원_2008-01-18_2007가합18730.md` (sha256 `101d062116b72646…`).
문장 대장: `docs/shmeet376/ledger/2009다3920.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2009Da3920

namespace I1

/-!
## 쟁점 2009다3920-1 — 보정용

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s8] 원문: "이 사건 주주총회 결의에 가결정족수 미달의 하자가 있다고 할 수 없다고 하여"

이 판결이 스스로 세운 법리로 증명함: enjoined_vote
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "2007. 8. 13. 자 피고 회사의 임시주주총회" -/
  f1 : w.meetingDate = some 20070813
  /-- [s8] 원문: "소외 2 외 4인의 이사선임안이 찬성 84,000주, 반대 76,000주로" -/
  f2 : w.matter = some .directorElection
  /-- [s8] 원문: "소외 1 패소판결이 선고되었고, 위 판결은 소외 1의 항소 및 상고(서울고등법원 2007나102450호, 대법원 2008다56378호)가 각 기각되어 2008. 11. 13. 확정된 사실" -/
  f3 : w.mainSuitLost = some true
  /-- [s8] 원문: "소외 2 외 4인의 이사선임안이 찬성 84,000주, 반대 76,000주로" -/
  f4 : w.castFor = some 84000
  /-- [s8] 원문: "소외 2 외 4인의 이사선임안이 찬성 84,000주, 반대 76,000주로" -/
  f5 : w.present = some 160000
  /-- [제1심 수원지방법원 2008-01-18 선고 2007가합18730 · b74] 원문: "소외 10이 32,000주(20%)를"
  상급심에서 파기·배척되지 않음: 원심이 제1심의 인정사실(제1항)을 그대로 인용했고(a29·a30), 상고이유는 가처분을 어긴 의결권 행사의 효력만 다투었다. 32,000주가 20%이므로 총수는 160,000주다(b74-b79의 주식수를 더해도 160,000주). -/
  f6 : w.total = some 160000
  /-- [제1심 수원지방법원 2008-01-18 선고 2007가합18730 · b180] 원문: "이사는 발행주식총수의 과반수에 해당하는 주식을 가진 주주가 출석하여 그 의결권의 과반수로 정하며(제23조)"
  상급심에서 파기·배척되지 않음: 원심이 제1심의 인정사실(제1항)을 그대로 인용했고(a29·a30), 정관의 정족수는 다투어지지 않았다. -/
  f7 : w.charterAttend = some (1, 2)

theorem holding (w : World) (hf : Findings w) : EnjoinedQuorum w := by
  refine ⟨hf.f3, 20070813, .directorElection, 160000, 160000, 84000, hf.f1, hf.f2, hf.f6, hf.f5, hf.f4, ?_, ?_⟩
  · simp only [Meets, level, base]
    rw [if_neg (by decide)]
    omega
  · intro a b h
    rw [hf.f7] at h
    cases h
    decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 20070813
    matter := some .directorElection
    mainSuitLost := some true
    castFor := some 84000
    present := some 160000
    total := some 160000
    charterAttend := some (1, 2) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2009Da3920
