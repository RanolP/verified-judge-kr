import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2005-05-13 선고 2004다71881 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2005-05-13_2004다71881.md` (sha256 `8c6bb08aaa4b49d4…`).
문장 대장: `docs/tort766/ledger/2004다71881.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2004Da71881

namespace I1

/-!
## 쟁점 2004다71881-1 — 보정용

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s28] 원문: "같은 조 제1항에 정한 3년의 단기소멸시효가 완성되었는지, 시효중단의 사유가 있는지 여부에 대하여도 심리, 검토하였어야 할 것으로 보인다"

**미증명** (court_undetermined): 대법원은 권리남용 재항변을 받아들인 원심을 배척하고, 장기시효의 기산점은 확인일이 아니며, 단기시효도 1999. 3. 11.부터 3년이 지난 뒤에 소가 제기되었다고 하면서도, 단기시효가 완성되었는지와 시효중단 사유가 있는지를 심리하라며 파기환송했다(s28, s31). 시효 완성이라는 결론은 내지 않았다. 두 기간이 모두 지난 뒤에 소가 제기되었다는 본문 요건만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "원고에 대한 불법행위가 된다고 본 것은 정당하고" -/
  f1 : w.basis = .tort
  /-- [s11] 원문: "피고 산하 국방부장관" -/
  f2 : w.debtor = .state
  /-- [s12] 원문: "2002. 12. 12. 이 사건 소를 제기하였다" -/
  f3 : w.claimDate = some 20021212

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "3년의 단기소멸시효 역시 원고가 위 확인서를 받은 1999. 3. 11.부터는 진행한다고 하여야 할 것인데" -/
  a1 : ∃ k, w.knewOn k ∧ k ≤ 19990311
  /-- [s26] 원문: "이 사건 청구에 대한 소멸시효의 기산점은 원고의 전역일 1959. 8. 1.이 아닌 피고의 확인일 1999. 3. 11.이라고 보아야 하므로 2002. 12. 12. 소송이 제기된 이 사건 청구의 소멸시효가 완성하지 아니하였다고 본 부분도 아래와 같은 이유에서 수긍하기 어렵다" -/
  a2 : ∃ t, w.tortOn t ∧ t ≤ 19590801

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ShortLapsed w ∧ LongLapsed w := by
  obtain ⟨k, hk, hk'⟩ := ha.a1
  obtain ⟨t, ht, ht'⟩ := ha.a2
  exact ⟨short_lapsed_intro w k 20021212 hf.f1 hk hf.f3 (addYears_lt_of_le hk' (by decide)),
    long_lapsed_of_ten w t 20021212 hf.f1 ht hf.f3 (addYears_lt_of_le ht' (by decide))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    claimDate := some 20021212
    knewOn := fun d => d = 19990311
    tortOn := fun d => d = 19590801 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl⟩, ⟨⟨19990311, rfl, by decide⟩, ⟨19590801, rfl, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2004Da71881
