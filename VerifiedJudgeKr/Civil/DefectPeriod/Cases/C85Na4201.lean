import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 서울고등법원 1986-06-16 선고 85나4201 (손해배상청구사건)

원문: precedent-kr `민사/하급심/서울고등법원_1986-06-16_85나4201.md` (sha256 `73b367243ad1f018…`).
문장 대장: `docs/sale573/ledger/85나4201.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C85Na4201

namespace I1

/-!
## 쟁점 85나4201-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s26] 원문: "이는 목적물의 수령후 지체없이 이를 검사하여 매도인에게 그 사실을 통지한 것으로 봄이 상당하고"

**미증명** (other): 순환. 수령 뒤 지체 없이 검사하여 통지했는지가 다툼이고, 도착 후 1개월 미만의 통지가 지체 없는 것인지를 사실에서 끌어내는 규칙이 없다. 법원의 결론(a1)을 전제로 받아야만 NoticeKept w가 나오므로 증명하지 않는다. 숨은 하자이고 6월 안에 청구했다는 부분은 "그렇지 않다 하더라도"에 이어지는 가정적 판단이고, 발견한 즉시 통지했다는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "이 사건 매매목적물의 하자담보책임으로 인한 손해배상청구권" -/
  f1 : w.basis = some .saleDefect ∨ w.basis = some .kindDefect
  /-- [s15] 원문: "1983.3.16. 여성용 돈피바지 7,500벌을 1벌당 미화 19.6불의 가격으로 피고가 제조하여 원고에게 공급하기로 하는 내용의 의류제조수출계약(이하 이 사건 계약이라 한다)을 체결한 사실" -/
  f2 : w.contracted = onDay 19830316

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "이는 목적물의 수령후 지체없이 이를 검사하여 매도인에게 그 사실을 통지한 것으로 봄이 상당하고" -/
  a1 : w.promptNotice

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .saleDefect
    contracted := onDay 19830316
    promptNotice := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 85나4201-2 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s27] 원문: "민법 제582조 소정의 6개월의 기간을 출소기간이라고 해석할 것도 아니므로 피고의 이에 관한 주장은 받아들일 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "이 사건 매매목적물의 하자담보책임으로 인한 손해배상청구권" -/
  f1 : w.basis = some .saleDefect ∨ w.basis = some .kindDefect
  /-- [s26] 원문: "다음해 1.10. 텔렉스를 통하여 하자있는 물품에 대한 전액배상을 피고에게 청구하기로 이르른 사실" -/
  f3 : w.demanded.by_ = some 19840110

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "1983.9.말 및 10월초에 덴마크의 로떼르담항에 도착된 후 위 마가젱 뒤 노르 산하 점포에 배포되었다가 그중 앞서 본 바와 같은 하자가 발견되어 위 마가젱 뒤 노르로.부터 수입선인 원고에게 그와 같은 사실이 통보되었으므로" -/
  a1 : w.knew.notBefore = some 19830901

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Timely w := by
  refine ⟨fun h => by rcases hf.f1 with h1 | h1 <;> simp [h1] at h, 19830901, 19840110, 6, ?_, by decide, Or.inl hf.f3, ?_, by decide⟩
  · exact Or.inr (Or.inr (Or.inl ⟨Or.inr hf.f1, ha.a1⟩))
  · exact Or.inr (Or.inl ⟨hf.f1, by decide⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .saleDefect
    knew := ⟨some 19830901, none⟩
    demanded := ⟨none, some 19840110⟩ }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.DefectPeriod.Cases.C85Na4201
