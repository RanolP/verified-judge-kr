import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 서울중앙지방법원 2008-10-28 선고 2008가합57925 (구상금등)

원문: precedent-kr `민사/하급심/서울중앙지방법원_2008-10-28_2008가합57925.md` (sha256 `35a0cbc82ce116f4…`).
문장 대장: `docs/corpnull429/ledger/2008가합57925.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2008GaHap57925

namespace I1

/-!
## 쟁점 2008가합57925-1 — hold-out(사후 검증)

법원의 결론: 분할 전 채무를 갚을 책임이 있다
[s114] 원문: "피고 회사는 신화이앤아이와 연대하여 분할합병일인 2007. 3. 12. 이전에 발생한 신화이앤아이의 원고 등에 대한 채무를 연대하여 변제할 책임이 있다"

**미증명** (no_facts): 순환: 원고가 회사가 알고 있는 채권자인지를 판결문은 연대보증과 대여의 경위에서 끌어낸 평가로만 말한다(s113-s114). 대표이사가 원고를 채권자로 알고 있었다거나 장부로 알려져 있었다고 인정한 문장은 없다. 예측하지 못한 손해의 우려가 없는 경우(noSurprise)가 아니라는 말도 없다. 분할 전 채무이고, 알고 있는 채권자라면 채권자보호절차를 지키지 못한 것이라는 조건부 명제만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s46] 원문: "신화이앤아이의 일부(전기공사업)를 피고 회사에게 분할합병하는 내용의" -/
  f1 : w.respondent = some .recipient
  /-- [s15] 원문: "원고는 2006. 10. 4. 신화이앤아이가 중소기업은행으로부터 받을 200,000,000원의 대출금채무를 담보해 주기 위하여" -/
  f2 : w.basisOn = some 20061004
  /-- [s46] 원문: "피고 회사와 신화이앤아이는 2007. 3. 12." -/
  f3 : w.splitOn = some 20070312
  /-- [s44] 원문: "신화이앤아이의 채권자들에 대한 개별적 최고절차는 별도로 거치지 않았고" -/
  f4 : w.individualNotice = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : PreSplit w ∧ (Known w → ¬ NoticeOk w) := by
  refine ⟨Or.inr (Or.inr (Or.inr ⟨_, _, hf.f2, hf.f3, by decide⟩)), fun hk hn => ?_⟩
  have h := hn.2 hk
  rw [hf.f4] at h
  cases h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    respondent := some .recipient
    basisOn := some 20061004
    splitOn := some 20070312
    individualNotice := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008가합57925-2 — hold-out(사후 검증)

법원의 결론: 무효의 소가 아닌 방법으로 다툴 수 없다
[s98] 원문: "앞서 본 바와 같이 분할합병의 무효는 소로서만 주장할 수 있으므로, 피고 회사의 위 주장은 이유 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s46] 원문: "회사분할 및 분할합병등기를 경료하였고" -/
  f1 : w.act = some .split
  /-- [s46] 원문: "신화이앤아이의 일부(전기공사업)를 피고 회사에게 분할합병하는 내용의" -/
  f2 : w.splitMerger = some true
  /-- [s98] 원문: "피고 회사는 이 사건 분할합병계약이 통정허위표시에 해당하여 무효라고 주장하나" -/
  f3 : w.form = some .indirect
  /-- [s28] 원문: "소외 4 명의로 주식을 소유하고 있던 휴면회사인 피고 회사에 신화이앤아이의 전기공사부분을 분할합병하기로 하고, 아래와 같은 내용의 2006. 11. 28.자 분할합병계약서" -/
  f4 : w.byContract = some true
  /-- [s46] 원문: "2007. 3. 12. 신화이앤아이의 일부(전기공사업)를 피고 회사에게 분할합병하는 내용의 회사분할 및 분할합병등기를 경료하였고" -/
  f5 : w.registered = some true

theorem holding (w : World) (hf : Findings w) : ReorgImproperForm w := by
  have _ := hf.f2
  exact ⟨Or.inr hf.f1, hf.f4, hf.f3, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .split
    splitMerger := some true
    form := some .indirect
    byContract := some true
    registered := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2008GaHap57925
