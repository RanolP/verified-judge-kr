# tort766 2004다33469-1, wage36 2020노1052-1 수정의 독립 검토

대상은 커밋 a3258802의 상태다(수정 커밋 67a3d139, 721b4e1b, note 수정 0324ed3f). 병합하지 않고 `git show`로 읽었고
대상 파일은 고치지 않았다. 에이전트 검토이고 **사람 검토 전**이다.

| 쟁점 | 판정 | 요지 |
|---|---|---|
| tort766 2004다33469-1 | **맞음** | a4·a5는 이 법원의 판단(s25)이고 결론을 받은 것이 아니다. 목표는 실제 다툼과 같다. 아래 두 가지를 표시한다 |
| wage36 2020노1052-1 | **틀림**(증명으로 남긴 것) | a4를 뺀 것은 맞다. 다툰 고의가 목표에서 빠졌고 쟁점의 결론(처벌 가능)은 상고심에서 파기됐다 |

## tort766 2004다33469-1

읽은 것: precedent-kr `민사/대법원/대법원_2008-05-29_2004다33469.md`의 대장 문장 전체(s1~s45), `Rules.lean`, 사건 파일.

- 전제의 출처: a4·a5의 s25는 `judgment` 문장이고 이 법원 자신의 판단이다. s27이 원심을 수긍한다.
- 순환: `lawful`(시효 완성) 자체를 전제로 받지 않았다. `Lapsed`는 a1(1951. 12. 16.까지는 알았음)과 3년, 소 제기일에서
  계산된다. `¬ waived ∧ NoBarGround`의 네 성분은 a2~a5를 그대로 되풀이하므로, 다툼의 중심(권리남용·시효이익 포기)은
  전부 법원 판단으로 채워진 증명이다.
- 목표와 다툼: s9·s23(권리남용 특별한 사정), s25·s26(포기·시효 불원용 태도, 현저한 부당)이 다툼이고 목표가 모두 담는다.
  s28 이후(입법부작위, 신뢰이익 침해)는 다른 청구다.
- 표시 1 (a5의 폭): s25의 배척은 "개정법률안이 의결·심의된 적이 있다는 점 등의 사정만으로는"에 대한 것이다.
  `∀ d, ¬ trustGivenOn d`는 이 사건에서 주장된 사정을 넘어 일반화한다. 같은 대장의 a2(장애사유)와 같은 방식이고,
  s26·s27이 항변을 받아들여 틀리지는 않는다.
- 표시 2 (남는 세계): 고친 이유가 "전제를 모두 만족하면서 `DefenseBarred`가 서는 세계가 있다"였는데, 진실규명결정일
  (`truthFindingDate`) 갈래로는 여전히 선다. 목표는 `¬ DefenseBarred`를 말하지 않고 `NoBarGround` 주석이 이 갈래를
  뺀다고 적으므로 목표가 틀린 것은 아니다. 판결에 진실규명결정은 나오지 않는다. `within6`은 `d`가 소 제기 뒤여도
  성립해(`c ≤ d + 6개월`) 규칙이 느슨하다. tort766 규칙 쪽에서 볼 점이다.

## wage36 2020노1052-1

읽은 것: 춘천지방법원 2020노1052 대장의 공소사실·주장·당심 판단·범죄사실·양형(s20~s62, s83~s100), 대법원 2022도742 전문.

- a1(근로자): 2022도742가 수긍했다. a2(사용자): 상고심이 따로 판단하지 않았고 파기 사유도 아니다. 유지할 수 있다.
- a3(`owed`): 상고심은 2013. 7.~2015. 6. 임금 차액과 2013. 10.~2014. 10. 연차수당에 "3년의 소멸시효 기간이 이미 경과한
  것으로 보인다"며 지급의무 존부에 다툴 근거가 있다고 했다. `owed`는 공소 전체에 대한 명제 하나라 이 부분까지 담는다.
  의무가 없다고 판단한 것은 아니고 퇴직금과 나머지 임금에는 영향이 없다(**애매**).
- a4를 뺀 것: 맞다. 파기 사유인 판단이다.
- 증명으로 남기는 것: **틀림**.
  - 다툰 요건(근로자성, 사용자, 고의. s26·s27) 가운데 고의가 목표에 없다. 다툰 요건이 목표에 없으면 `¬ NoIntent`를
    넣고 전제가 없으면 미증명인 것이 이 검토 묶음의 방식이다.
  - 상고심은 근로기준법 위반 부분을 **전부** 파기했다. 대장의 결론 "처벌할 수 있다"는 유지되지 않은 결론이다.
  - 전제를 모두 만족하면서 고의가 부정되어 `Exempt`가 서는 세계가 있다(아래).
  - 남기자는 쪽의 근거: `Offense`는 `lawful`의 허용 목표이고 고의를 말하지 않으며 note가 그 뜻을 적는다. 시효가 지나지
    않은 부분의 고의는 상고심이 잘못이라고 하지 않았다.
- 고치는 방법: `status: unproved`, `unproved_kind: court_undetermined`(파기환송), `partial: Offense w`로 둔다.
  `-2`(퇴직급여법)는 s13이 수긍했으므로 그대로다. 집계와 `ledger_gaps.txt`를 함께 고친다. 환송심 판결이 있으면 그것을
  대장으로 쓰는 것이 낫다(찾지 않았다).

## 재현

`a3258802`의 `Basic.lean`, 두 `Rules.lean`, 두 사건 파일을 임시 폴더에 풀어 `lean -R . -o`로 만들고 아래 두 파일을
컴파일했다. 7개 파일 모두 `exit=0`(Lean 4.15.0).

```lean
-- RevTort.lean
import VerifiedJudgeKr.Civil.TortLimitation.Cases.C2004Da33469
open VJK.Civil.TortLimitation VJK.Civil.TortLimitation.Cases.C2004Da33469.I1
def w1 : World := { model with truthFindingDate := some 20010101 }
example : Findings w1 := ⟨rfl, rfl, rfl⟩
example : Assessments w1 := ⟨⟨19511216, rfl, by decide⟩, ⟨id, fun _ h => h⟩, id, id, fun _ h => h⟩
example : DefenseBarred w1 := by
  refine Or.inr (Or.inr ⟨20010101, 20010217, Or.inr (Or.inr ⟨rfl, rfl⟩), rfl, ?_⟩)
  exact Timely.within6 (by decide) (by decide)
```

```lean
-- RevWage.lean
import VerifiedJudgeKr.Labor.WageSettlement.Cases.C2020No1052
open VJK.Labor.WageSettlement VJK.Labor.WageSettlement.Cases.C2020No1052.I1
def w1 : World := { model with disputable := True }
example : Findings w1 := ⟨rfl, rfl, rfl, rfl, rfl⟩
example : Assessments w1 := ⟨trivial, by simp [w1, model, Employer], trivial⟩
example : Offense w1 ∧ NoIntent w1 ∧ Exempt w1 := by
  refine ⟨holding w1 ⟨rfl, rfl, rfl, rfl, rfl⟩ ⟨trivial, by simp [w1, model, Employer], trivial⟩, trivial, ?_⟩
  simp [Exempt, NoIntent, w1]
```
