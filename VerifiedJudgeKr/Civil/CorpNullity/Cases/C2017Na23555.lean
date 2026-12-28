import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대구고등법원 2018-06-21 선고 2017나23555 (이사회결의및주주총회결의부존재확인)

원문: precedent-kr `민사/하급심/대구고등법원_2018-06-21_2017나23555.md` (sha256 `04e40b5c10ada36b…`).
문장 대장: `docs/corpnull429/ledger/2017나23555.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2017Na23555

namespace I1

/-!
## 쟁점 2017나23555-1 — hold-out(사후 검증)

법원의 결론: 주권발행 전 주식 양도가 회사에 효력이 있다
[s59] 원문: "피고 회사의 성립 후 6월이 경과하였으므로 피고 회사의 주권발행 전 주식은 당사자의 의사표시만으로 양도할 수 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "2013. 3. 22. ‘시라아트 주식회사’라는 상호로 설립된 주식회사" -/
  f1 : w.baseOn = some 20130322
  /-- [s23] 원문: "회사 설립 후 현재까지 주권을 발행하지 아니하였다" -/
  f2 : w.certIssued = some false
  /-- [s29] 원문: "원고들은 2016. 8. 19. 피고보조참가인(이하 ‘참가인’이라 한다)과 사이에, 원고들이 참가인에게 이 사건 주식 300,000주를 1,300,000,000원에 양도하는 주식양도·양수계약" -/
  f3 : w.transferOn = some 20160819

theorem holding (w : World) (hf : Findings w) : TransferOk w := by
  exact Or.inl ⟨hf.f2, Or.inl ⟨_, hf.f3, by decide⟩, Or.inl (Or.inr ⟨_, _, hf.f1, hf.f3, by decide⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    baseOn := some 20130322
    certIssued := some false
    transferOn := some 20160819 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017나23555-2 — hold-out(사후 검증)

법원의 결론: 회사에 대한 관계에서 주식 양수인이 주주다
[s67] 원문: "이 사건 계약 해제로 이 사건 주식 전부가 원고들에게 복귀하였으므로"

**미증명** (rule_gap): 법원은 양도계약이 해제되면 주식이 당연히 양도인에게 복귀하고(s58, s67), 해제 전에 다시 양수한 사람은 확정일자 있는 통지·승낙을 갖추지 못해 민법 제548조 제1항 단서의 제3자가 아니라고 했다(s105~s107). 규칙(HoldsShares)은 양수인이 양도로 주주가 되는 것만 담고, 해제로 인한 복귀와 해제에서 보호되는 제3자의 요건은 담고 있지 않다. 원고들 자신은 확정일자 있는 통지를 갖춘 양수인이 아니어서 우열 규칙(Prior)으로도 옮길 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "회사 설립 후 현재까지 주권을 발행하지 아니하였다" -/
  f1 : w.certIssued = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    certIssued := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2017Na23555
