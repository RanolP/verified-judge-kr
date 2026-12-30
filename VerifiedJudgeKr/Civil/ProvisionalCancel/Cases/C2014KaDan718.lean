import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 부산지방법원 동부지원 2014-05-19 선고 2014카단718 (가처분취소)

원문: precedent-kr `민사/하급심/부산지방법원 동부지원_2014-05-19_2014카단718.md` (sha256 `25710f6f5b8a690a…`).
문장 대장: `docs/prov288/ledger/2014카단718.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2014KaDan718

namespace I1

/-!
## 쟁점 2014카단718-1 — 검증용(사후 검증)

법원의 결론: 신청할 자격이 있다
[s25] 원문: "신청인은 사정변경으로 인한 가처분결정의 취소신청을 할 수 있는 신청인적격이 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "신청인은 2014. 2. 27. 신청외인으로부터 이 사건 토지를 매수하고 2014. 3. 6. 소유권이전등기를 마쳤다" -/
  f1 : w.applicant = some .transferee
  /-- [s34] 원문: "이 사건 가처분결정의 취소를 구하는 이 사건 신청" -/
  f2 : w.remedy = some .cancel
  /-- [s25] 원문: "사정변경으로 인한 가처분결정의 취소신청" -/
  f3 : w.ground = some .changed

theorem holding (w : World) (hf : Findings w) : Standing w := by
  simp [Standing, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applicant := some .transferee
    remedy := some .cancel
    ground := some .changed }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014카단718-2 — 검증용(사후 검증)

법원의 결론: 신청인이 든 취소사유가 있다
[s34] 원문: "이 사건 가처분결정은 민사집행법 제288조 제1항 제1호에 의하여 취소되어야 할 것이므로"

**미증명** (rule_gap): [순환] 법원은 바로 집행할 수 없는 사정이 있었음을 인정하면서도(s27) 농지취득자격증명을 받을 가능성이 희박하고 10년이 지나도록 조치가 없었다는 점 등을 종합해 보전의 필요성이 소멸했다고 했다(s28-s32). 규칙의 titleUnused는 장애가 없을 것을 요구할 뿐 장애가 있어도 필요성이 소멸하는 경우를 담지 않는다. 장애 유무가 다툼이므로 ¬ w.obstacle이나 필요성 소멸 판단을 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "이 사건 가처분결정은 민사집행법 제288조 제1항 제1호에 의하여" -/
  f1 : w.ground = some .changed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ProvisionalCancel.Cases.C2014KaDan718
