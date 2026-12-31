# wage36 규칙 설계 메모

규칙: `VerifiedJudgeKr/Labor/WageSettlement/Rules.lean`, 어휘·목표: `docs/wage36/rules.json`.
시범 판결: 2002도5044, 2005도4462, 2023도188 (`VerifiedJudgeKr/Labor/WageSettlement/Cases/`).

## 결론의 구조

- `Offense w` = 본문 요건(객관적 구성요건): `worker ∧ Employer ∧ Terminated ∧ owed ∧ NonPayment`.
  유죄의 확정이 아니다. 고의·책임·단서·소추조건이 "없음"은 판결문에 구절이 없으면 전제할 수 없어 따로 뒀다.
- `Exempt w` = 처벌되지 않는 사유: `LostAuthority ∨ NoIntent ∨ Excused ∨ Extended ∨ Barred`.
- `lawful` 목표: `Offense w`, 법원이 사유를 배척한 구절이 있으면 `Offense w ∧ ¬ Exempt w`(또는 사유 하나의 부정).
  요건 하나만 판단한 쟁점은 약한 목표(`Employer w`, `Terminated w`, `Terminated w ∧ NonPayment w ∧ ¬ Extended w`, `¬ Extended w`, `¬ Barred w`).
- `unlawful` 목표: `¬ Offense w` 또는 `Exempt w`.
- `¬ NoIntent w`와 `¬ Excused w`는 약한 목표에 넣지 않았다. `¬ Excused w`는 "불가피한 사정이 없다"는 판단 전제 하나(`¬ w.impossible`)를 되풀이하면 닫히기 때문이다(검토에서 뺌). `Offense w ∧ ¬ Excused w`는 남아 있다.
- `¬ NoIntent w`: `NoIntent`가 평가 술어 `disputable` 하나라서, 그 판단을 전제로 받으면 순환이다.
  고의만 판단한 유죄 쟁점은 다른 요건의 구절이 없으면 미증명으로 남는다.

## 옛 Bool 입력이 바뀐 곳

| 옛 입력 | 새 구조 | 종류 |
|---|---|---|
| `date`(없으면 선고일) | `endDate : Option Date`(지급사유 발생일). 선고일로 채우지 않는다 | 원자 사실 |
| `kind` | `charge`(.lsa 근로기준법 제36조·구 제30조 / .rba 퇴직급여법 제9조). 판결문이 적은 적용 법조 | 원자 사실 |
| `employee` | `worker` | 평가적 원시 술어 |
| `employer` | `Employer` 규칙: `role`(사업주·법인 대표자, 원자 사실) 또는 `manages`·`actsForOwner`(평가). 14일 경과 당시의 지급권한은 `LostAuthority` 규칙: `authLost` 날짜와 `endDate`의 날짜 계산, 또는 `endAfterAuthLost` | 규칙 + 원자 사실 + 평가 2개 |
| `retired` | `Terminated` 규칙: `endKind`(사망·퇴직·해고), `dismissalRevoked`(원자 사실), 해고면 `dismissalEffective`(평가) | 규칙 + 평가 1개 |
| `unpaid` | 둘로 나눔. 지급의무의 존재·금품 해당성은 `owed`(평가). 기간 안에 안 줬다는 것은 `NonPayment` 규칙: 퇴직일이 1980. 12. 31. 전이면 `demanded ∧ unpaidAfterDemand`, 그 밖에는 `paidWithin14 = some false` 또는 `unpaidThrough` 날짜가 14일 말일 이후 | 평가 1개 + 규칙 |
| `extension` | `Extended` 규칙: `AgreedInTime`(법원이 직접 인정한 `extAgreed`, 없으면 합의일 `extAgreedOn`: 퇴직일이 1980. 12. 31. 이후면 14일 날짜 계산, 1961. 12. 4.~1980. 12. 30.이면 14일 안의 합의는 날짜로 서고 그 뒤는 `agreedInClaimRegime`, 1961. 12. 4. 전이면 `agreedInClaimRegime`), `unpaidAtExtended`(연장 기일까지 미지급) | 원자 사실 규칙 + 평가 1개 |
| (연장 단서의 시작) | `Extended`는 퇴직일이 1961. 12. 4.(법률 제791호) 이후이거나 `extensionBefore1961`이어야 선다. 그 전 퇴직에는 날짜·합의 사실만으로 `Extended`가 서지 않는다. `¬ Extended`는 `unpaidAtExtended = some true`나 `extAgreed = some false`로는 선다 | 평가 1개 |
| `demanded` | 1980. 12. 31. 전 퇴직의 `NonPayment`: `demanded ∧ unpaidAfterDemand`(청산 요구와 그 뒤 당시 기한 안의 미지급) | 원자 사실 1개 + 평가 1개 |
| `disputeGround` | `disputable` → `NoIntent`(법리 2007도1539) | 평가적 원시 술어 |
| `unavoidable` | `bestEfforts ∧ impossible` → `Excused`(법리 2001도204, 2005도157, 94도1477). 법리가 "성의와 노력을 다함"과 "그래도 막을 수 없음"을 함께 요구하므로 둘로 나눴다 | 평가 2개 |
| `noPunishWish` | `Barred` 규칙: `noPunishWish`, `wishTiming`(공소제기 전/제1심 선고 전/후), `BarRegime`(시행일과 죄 성립일의 날짜 계산 또는 `barInForceAtRuling`), 상위 수급인에 대한 의사표시는 `wishToUpper ∧ wishCovers`(평가, 2018도2720) | 원자 사실 규칙 + 평가 1개 |

평가적 원시 술어 9개: `worker`, `owed`, `dismissalEffective`, `manages`, `actsForOwner`, `disputable`, `bestEfforts`, `impossible`, `wishCovers`.
근로자성, 다툴 만한 근거, 불가피한 사정은 판결문이 "여러 사정을 종합해 판단한다"고 하므로 원자 사실로 환원하지 않았다.

## 가져오지 않은 옛 보정

- **적지 않은 요건을 충족된 것으로 본 기본값**(`given x = x.getD true`, `givenNot`). 옛 규칙은 판결문에 없는 요건을 다툼 없는 것으로 채웠다. 새 구조에서는 구절이 없으면 미증명(`no_facts`)이다.
- **사건 날짜가 없으면 선고일로 대신한 것**.
- **반의사불벌을 지급사유 발생일로만 가른 것**. 2005도4462는 시행 전 행위(2003년 퇴직)에도 형법 제1조 제2항으로 적용했다. 옛 `literal`은 이 사건을 처벌 가능으로 냈다. 새 규칙은 죄 성립일이 시행일 이후이거나 판결 당시 조항이 시행 중이면 적용한다(근로기준법 위반만. 퇴직급여법 위반에 같은 법리를 말한 판결문은 이 영역에 없어 넣지 않았다).
- **근로기준법 반의사불벌이 2026. 10. 8. 끝난다고 본 것**(`noPunishWage.2`). 틀렸다. 현행 조문을 보면 법률 제21533호는 제109조 제2항을 지우고 같은 내용을 제107조 제2항으로 옮기면서 명단 공개 체불사업주 단서를 붙였다. 반의사불벌은 이어진다. 단서는 `ListedException`으로 옮기고 `Barred`가 `¬ ListedException w`를 요구한다(판결문 전체에 명단 공개 표기가 없으면 `w.listed = none`, `whole_text_fields`). `versions.md`의 "삭제" 행은 고치지 않았다(옛 자료).
- **연장 합의만 있으면 불성립으로 본 것**. 2023도188에 따라 연장 기일까지 미지급이면 단서에 해당하지 않는다.
- `disputeGround`·`unavoidable` 자체는 보정이 아니라 판결문이 말한 법리라서 `[법리]`로 남겼다.

## 옮기지 않은 것

- 1980. 12. 31.(법률 제3349호) 전 체계에서 청산 요구일로부터 기한을 날짜로 계산하는 것. 기한 안의 미지급은 `unpaidAfterDemand`로 받는다.
- `extAgreed = some false`는 퇴직일을 보지 않는다. 발생일부터 14일을 기준으로 "합의 없음"을 인정한 것이어도 1981년 전 퇴직에서 `¬ Extended`가 선다(남은 한계. 지금 이에 기대는 1981년 전 증명은 없다).
- 근로기준법 제44조(직상 수급인 연대책임), 죄수, 공소시효(2005도8364-2), 형량.
- 퇴직금 발생 요건(계속근로 1년, 상시 근로자 수와 부칙 적용 시기), 포괄임금, 소멸시효는 `owed` 판단에 들어 있다.
- 해고의 효력 요건(제23조 정당한 이유, 제27조 서면 통지)은 `dismissalEffective` 판단에 들어 있다.
- 94도1477의 "특별한 사정이 없는 한", 단서의 "특별한 사정이 있을 경우". 98도1759가 합의가 있는 이상 처벌 대상에서 제외된다고 해서 `Extended`에 요건으로 두지 않았다. 조문 문언보다 넓다.
- 2007도3436(법정기간 뒤 제3자의 대위변제는 무관)은 `NonPayment`가 14일 안의 지급만 보므로 따로 규칙이 없다.

## 조문으로 확인하지 못한 점

- **구 근로기준법 조문**. 제30조는 법률 제286호(1953)·제791호(1961. 12. 4.)·제2708호(1975. 1. 1. 시행)·제3349호(1980. 12. 31.) 판의 원문을 legalize-kr `kr/근로기준법/법률.md` 이력에서 읽었다(로컬 클론은 부분 클론이라 본문은 GitHub에서 받았다). 1953년법의 제109조·제14조·제15조와 벌칙의 적용 관계는 대조하지 않았다. `data/statutes/근로기준법/구법_1953/`에는 sha256만 있다.
- **2005. 7. 1. 근로기준법 제112조 제2항, 2012. 7. 26. 퇴직급여법 제44조 단서의 원문**. 시행일은 `index.tsv`의 조문 변경 행과 판결문(2005도4462 s24~s27, 2018도2720 s7)으로 확인했다. 퇴직급여법 쪽은 원문도 판결문 인용도 찾지 못했고 `versions.md`의 과거 확인에 기댄다.
- **명단 공개 사업주 단서의 시작**. 근로기준법 제20520호(2025. 10. 23. 시행) 부칙 제8조, 퇴직급여법 제21135호(2025. 11. 11. 시행) 부칙 제2조에 따라 그날 이후 성립한 죄에 적용한다(LEGALIZE_KR 대조).
- **퇴직급여법 제43조(법률 제21475호) 시행일**. 부칙이 "공포 후 6개월"이라 2026. 9. 17.로 계산했다. 2005. 12. 1.~2012. 7. 26. 사이 구 제31조 조문도 보지 못했다.
- **14일의 계산**. 민법 제157조·제159조(초일 불산입)로 말일을 발생일 + 14일로 뒀다. 2002도5044(9. 30. → 10. 15. 경과)와 2022도742(6. 27. → 7. 12. 성립)와 맞는다. 2005도8364는 3. 4. 퇴직에 "3. 18.경" 성립이라고 적어 하루 다르다. 민법 조문은 `data/statutes`에 없다.
- **사망과 퇴직급여법 제9조**. 조문은 "퇴직한 경우"만 적는다. `Terminated`는 사망을 근로기준법 제36조 위반(`charge = .lsa`)에서만 지급사유로 본다. 퇴직급여법 위반에서 사망을 퇴직으로 볼지는 옮기지 않았다(그 경우 `¬ Terminated w`로 무죄를 끌어내면 안 된다).
- **관리인의 사용자 지위**. 관리인을 지위만으로 사업경영담당자로 본다는 법리는 판결문에 없다. 86도830은 권한이 관리인에게 전속해 대표이사가 의무를 지지 않는다고만 했고, 94도1477은 관리인의 죄책을 전제했을 뿐이며, 83도1850은 "실질상 회사를 위하여 직무를 집행"한 사실을 들어 사용자로 인정했다. 그래서 `Role.trustee`와 법리 `trustee`를 지웠다(검토). 관리인은 `manages`·`actsForOwner` 판단으로 받는다.
- `barInForceAtRuling`은 선고일을 문장으로 인용할 수 없어 둔 Bool 사실이다(판결문이 그 조항을 시행된 법으로 적은 구절을 출처로 한다).

## 시범 결과

| 사건 | 쟁점 | 결과 |
|---|---|---|
| 2002도5044 | 해임 뒤 14일 경과 | `Exempt w` 증명(판단 전제 0). 해임일·퇴직일의 날짜 계산 |
| 2005도4462-1 | 반의사불벌 | `Exempt w` 증명(판단 전제 0). 단서 배제는 `w.listed = none`(판결문 전체) |
| 2005도4462-2 | 불가피한 사정 | 미증명(`no_facts`). 노력에 관한 구절이 없다 |
| 2023도188 | 연장 기일 미지급 | 약한 목표 `Terminated w ∧ NonPayment w ∧ ¬ Extended w` 증명. 사용자·근로자·지급의무는 공소사실 요지에만 있다 |

짧은 상고기각 판결은 피고인의 지위나 근로자성을 적지 않는 경우가 많아(예: 2011도3015) `Offense w` 전체는 미증명이 많을 것으로 보인다.


## 검토에서 고친 것

- `Role.trustee`와 법리 `trustee` 삭제: 출처 판결문(86도830, 94도1477)에 "관리인은 사업경영담당자다"라는 법리가 없다.
- `Terminated`: 사망은 근로기준법 제36조 위반에서만(퇴직급여법 제9조 문언은 "퇴직한 경우").
- `Barred`에 단서 부정(`¬ ListedException w`) 추가. `listedDefaulter : Bool` → `listed : Option Bool`(`whole_text_fields`).
  지급사유 발생일을 모르면 `listed = some true`만으로 단서에 해당하는 것으로 둔다(반의사불벌을 넓게 인정하지 않도록).
- `extAgreedOn : Option Date`와 `AgreedInTime` 추가: 합의일만 적힌 판결문에서 "14일 이내"를 옮기는 사람이 계산해 `extAgreed = some true`로 넣지 않도록 했다.
- 목표: `¬ Excused w` 삭제(판단 전제 하나의 되풀이), `Terminated w ∧ NonPayment w ∧ ¬ Extended w` 추가(약한 목표).
- `Charge.rba` 주석의 시행일(법률 제18038호는 2022. 4. 14. 시행).
- 그대로 둔 것: `Excused = bestEfforts ∧ impossible`(법리 문장이 "성의와 노력을 다했어도"와 "방지할 수 없었다"를 함께 적는다),
  `LostAuthority`가 "특별한 사정이 없는 한"을 요건으로 두지 않은 것(판결문은 원칙-예외로 적고, 예외가 없다는 구절이 없는 판결(94도1477)도 그대로 결론을 냈다),
  `barInForceAtRuling`(법원이 개정 조항이 시행되었다고 적은 구절을 출처로 하는 사실).

## 2027-01 규칙 추가

- `TimeBarred`(공소시효 완성): 형사소송법 제249조 제1항 제5호·제253조, 법률 제8730호 부칙 제3조(legalize-kr 원문 확인). 2005도8364-2를 증명했다.
  위의 "옮기지 않은 것"에서 공소시효는 빠진다. 옛 3년 문언은 판결문(s21·s30)의 인용으로 확인했다.
- `Exempt`에는 넣지 않았다. 넣으면 이미 증명된 결론의 뜻이 넓어진다. `Offense w ∧ ¬ Exempt w`는 시효가 남았다는 뜻이 아니다.
- 2026. 9. 17. 뒤에 성립하는 죄는 벌칙이 무거워져(5년 이하의 징역) 기간을 정하지 않았다.
- 사람이 볼 점: 2005도8364-2의 퇴직일(2000. 3. 4.경)은 "그 뒤에는 사용자가 아니다"라는 다툰 판단을 거쳐 대법원이 직접 인정한 날이다. 예전 대장은 공소사실의
  퇴직일(2002. 7. 11.)을 적고 사용자가 아니라는 것만 부분 증명했다. 시효 정지 사유가 없다는 것은 판결문 전체에 표기가 없다는 것(`whole_text_fields`)으로 받았다.
