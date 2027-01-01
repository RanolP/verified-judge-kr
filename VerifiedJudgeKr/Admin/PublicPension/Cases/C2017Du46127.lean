import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2018-05-30 선고 2017두46127 (퇴직급여등제한지급처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2018-05-30_2017두46127.md` (sha256 `a06d61ed472ad167…`).
원심: 서울고등법원 2017-05-11 선고 2016누77454, precedent-kr `일반행정/하급심/서울고등법원_2017-05-11_2016누77454.md` (sha256 `828ba6288ae04aa4…`).
제1심: 서울행정법원 2016-11-17 선고 2015구합72443, precedent-kr `일반행정/하급심/서울행정법원_2016-11-17_2015구합72443.md` (sha256 `b0328bb52a710716…`).
문장 대장: `docs/opens65/ledger/2017두46127.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2017Du46127

namespace I1

/-!
## 쟁점 2017두46127-1 — 보정용

법원의 결론: 급여 감액사유에 해당한다
[s23] 원문: "이 사건 조항의 ‘금품 수수로 인하여 징계 해임된 경우’에 해당한다"

이 판결이 스스로 세운 법리로 증명함: giving_counts
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 서울행정법원 2016-11-17 선고 2015구합72443 · b10] 원문: "원고가 금전적 비리로 징계해임된 때에 해당한다는 이유로 공무원연금법 제64조 제1항 제3호"
  상급심에서 파기·배척되지 않음: 원심(a11)이 제1심 판결 이유를 그대로 인용했고, 처분의 내용은 다툼 없는 사실이다(b13). -/
  f1 : w.reason = some .removal
  /-- [제1심 서울행정법원 2016-11-17 선고 2015구합72443 · b9] 원문: "2014. 12. 18. ‘① 원고가 2014. 7. 3. 소외 1(대판: 소외인)에게 전 국회의원을 통하여 자신의 승진을 인사권자인 제주특별자치도 도지사에게 부탁하도록 의뢰하면서 700만 원을 교부하고, ② 원고의 배우자인 소외 2가 2011. 9.부터 2014. 8. 6.까지 소외 1에게 원고의 승진 청탁을 의뢰하면서 합계 7,600만 원을 교부하여 지방공무원법 제53조(청렴의무), 제55조(품위유지의무), 제주특별자치도 공무원 행동강령 제9조(인사청탁 등 금지의무)를 위반하였다’는 이유로 해임되었다"
  상급심에서 파기·배척되지 않음: 원심(a11)이 제1심 판결 이유를 그대로 인용했고(추가한 문단 a12는 법리뿐이다), 대법원은 원고 배우자의 행위까지 징계사유로 본 점만 적절하지 않다고 했다(s24). 해임일은 다투어지지 않았고 대법원 s20도 같은 해임을 전제로 했다. -/
  f2 : w.removedOn = some 20141218
  /-- [s21] 원문: "‘원고 배우자의 금품 교부행위’는 원고에 대한 징계사유로 삼을 수 없지만 ‘원고의 금품 교부행위’가 지방공무원법 제55조 및 제주특별자치도 공무원 행동강령 제9조 위반에는 해당하고, 그 사유만으로도 해임이 적법하게 유지될 수 있다는 이유로" -/
  f3 : w.misconducts = some [.gave .dutyOrPost]
  /-- [s20] 원문: "지방공무원인 원고는" -/
  f4 : w.scheme = some .civil
  /-- [제1심 서울행정법원 2016-11-17 선고 2015구합72443 · b10] 원문: "원고의 퇴직급여 및 퇴직수당을 각 1/4 감액하여 지급하는 처분을 하였다"
  상급심에서 파기·배척되지 않음: 원심(a11)이 제1심 판결 이유를 그대로 인용했고(추가한 문단 a12는 법리뿐이다), 대법원은 원고 배우자의 행위까지 징계사유로 본 점만 적절하지 않다고 했다(s24). 처분의 내용은 다툼 없는 사실이다(b13). -/
  f5 : w.part = some .whole

theorem holding (w : World) (hf : Findings w) : Ground w .amended := by
  exact Or.inr (Or.inr ⟨hf.f1, ⟨20141218, hf.f2, Or.inl ⟨Or.inl (Or.inl ⟨hf.f5, hf.f4⟩), by decide⟩⟩, Or.inl hf.f5, _, hf.f3, ⟨_, List.mem_singleton.mpr rfl, trivial⟩, Or.inl fun m hm => by simp at hm; subst hm; trivial⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reason := some .removal
    removedOn := some 20141218
    misconducts := some [.gave .dutyOrPost]
    scheme := some .civil
    part := some .whole }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2017Du46127
