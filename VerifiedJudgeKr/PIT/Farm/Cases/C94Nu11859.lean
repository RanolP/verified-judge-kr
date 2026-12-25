import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1995-02-03 선고 94누11859 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-02-03_94누11859.md` (sha256 `ad04711139655169…`).
문장 대장: `docs/farm69/ledger/94누11859.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C94Nu11859

namespace I1

/-!
## 쟁점 94누11859-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "경험칙에 반한 증거의 취사로 채증법칙을 위반하고, 위 소득세법 제5조 제6호 (라)목 및 같은법시행령 제14조 제3항의 규정에 관한 법리를 오해하여 판결결과에 영향을 미친 위법을 저지른 것이라 할 것이므로"

**미증명** (court_undetermined): 대법원은 원심이 증거를 잘못 배척했고(채증법칙 위반) 생계나 세대를 같이하는 가족의 경작도 자경이라는 법리를 오해했다고 하여 파기환송했을 뿐, 비과세 요건을 갖추었다는 결론은 내지 않았다. 판결문에는 경작 기간의 거주지가 농지소재지(같은·연접 시·구·읍·면 또는 20km 이내)인지(1992년 양도분이라 재촌 요건이 있다), 양도일 현재 농지였는지를 인정한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1993.12.31. 법률 제4661호로 개정되기 전의 것) 제5조 제6호 (라)목" -/
  f1 : w.basis = .pit5d
  /-- [m1] 원문: "구 소득세법시행령(1993.12.31. 대통령령 제14083호로 개정되기 전의 것) 제14조 제3항" -/
  f2 : w.decreeBefore = some 14083
  /-- [s7] 원문: "위 토지를 원고의 소유로 하여 1964.12.22. 이 사건 토지에 관하여 일반농지의소유권이전등기등에관한특별조치법(법률 제1657호)에 의하여 원고 명의의 소유권이전등기를 경료하는 한편, 장손으로서 원고의 형인 소외 4에게는 자신이 경작하고 있던 다른 농토 중 일부를 증여하여 그 명의로 위 특별조치법에 의하여 소유권이전등기를 경료하여 주고서 이 사건 토지 등을 계속 경작하여 왔던 사실, 원고는 1950.10.20.생으로서 조부인 위 망 소외 1과 형인 위 소외 4와 함께 경남 밀양군 (주소 1 생략)에서 거주하여 오다가 1979.6.26. 대우중공업주식회사에 입사하여 서울로 그 거주지를 옳긴 후" -/
  f3 : { tiller := .household, start := 19641222, stop := 19790626 } ∈ w.spells

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ s, s ∈ w.spells ∧ TillerOk w s.tiller ∧ 96 ≤ s.months := by
  exact ⟨_, hf.f3, hf.f1, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5d
    decreeBefore := some 14083
    spells := [{ tiller := .household, start := 19641222, stop := 19790626 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C94Nu11859
