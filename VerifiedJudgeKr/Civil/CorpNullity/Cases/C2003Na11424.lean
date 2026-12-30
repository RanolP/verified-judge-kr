import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 부산고등법원 2004-03-31 선고 2003나11424 (약정금)

원문: precedent-kr `민사/하급심/부산고등법원_2004-03-31_2003나11424.md` (sha256 `306a597491395edb…`).
문장 대장: `docs/corpnull429/ledger/2003나11424.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2003Na11424

namespace I1

/-!
## 쟁점 2003나11424-1 — hold-out(사후 검증)

법원의 결론: 분할 전 채무를 갚을 책임이 있다
[s32] 원문: "피고 회사는 한주종건과 연대하여 원고에게 위 약정금의 잔금 140,000,000원 및 이에 대한 지연손해금을 지급할 의무가 있다"

**미증명** (no_facts): 순환: 개별 최고가 없어 LimitedByNotice가 서지 않는 것까지는 증명되지만, ¬ Limited에는 원고가 분할을 미리 알아 예측하지 못한 손해를 입을 우려가 없는 경우(noSurprise)가 아니라는 것도 필요하다. 피고가 원고는 분할 사실을 알고도 이의를 내지 않았다고 다투었고(s40), 법원은 알고 있었다고 인정할 증거가 부족하다고 배척했다(s41). 다툰 점에 대한 결론이므로 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "도급공사업에 관한 권리와 의무 일체를 분할하여 피고 회사를 설립하기로 하고" -/
  f1 : w.respondent = some .recipient
  /-- [s18] 원문: "한주종건은 1998. 11. 25. 원고가 신용보증기금에게 구상금채무 중 금 2억 원을 대위변제하면 이를 1999. 11. 30.부터 2002. 11. 30.까지 7차례에 걸쳐 분할변제하겠다는 약정을 하였고" -/
  f2 : w.basisOn = some 19981125
  /-- [s20] 원문: "2000. 4. 26. 주주총회의 분할승인 결의를 거쳐" -/
  f3 : w.route = some .resolution
  /-- [s22] 원문: "피고 회사는 분할되는 한주종건의 채무 중에서 한주종건이 출자한 재산에 관한 채무만을 부담하기로 함에 따라" -/
  f4 : w.clause = some .contributed
  /-- [s23] 원문: "분할공고를 하였으나" -/
  f5 : w.publicNotice = some true
  /-- [s23] 원문: "원고 등 알고 있는 채권자들에 대하여 개별적으로 이의제출의 최고를 하지는 아니하였다" -/
  f6 : w.individualNotice = some false
  /-- [s20] 원문: "2000. 4. 26. 주주총회의 분할승인 결의를 거쳐 같은 해 6. 28." -/
  f7 : w.splitOn = some 20000628

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "원고 등 알고 있는 채권자들" -/
  a1 : w.knownCreditor

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : PreSplit w ∧ ¬ NoticeOk w := by
  refine ⟨Or.inr (Or.inr (Or.inr ⟨_, _, hf.f2, hf.f7, by decide⟩)), fun h => ?_⟩
  have h2 := h.2 (Or.inr (Or.inr ha.a1))
  simp [hf.f6] at h2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    respondent := some .recipient
    basisOn := some 19981125
    route := some .resolution
    clause := some .contributed
    publicNotice := some true
    individualNotice := some false
    splitOn := some 20000628
    knownCreditor := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2003Na11424
