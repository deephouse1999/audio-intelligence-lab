# Audio Feature Dictionary

| Feature | Definition | Plain meaning | Possible DJ use | Auto from MP3 |
|---|---|---|---|---|
| BPM | Beats per minute. | 곡의 빠르기입니다. | 템포 매칭과 전환 후보 탐색 | Y |
| RMS Energy | Average signal energy. | 평균적인 소리 크기입니다. | 에너지 곡선과 빌드업 확인 | Y |
| Peak Amplitude | Maximum amplitude. | 가장 크게 튀는 순간입니다. | Drop, 킥, 강한 타격점 탐지 | Y |
| Dynamic Range | Difference between quiet and loud parts. | 조용한 부분과 큰 부분의 차이입니다. | 임팩트 있는 구간과 압축감 판단 | Y |
| Bass Energy | Low frequency energy. | 저역 에너지입니다. | 킥/베이스 강도와 충돌 판단 | Y |
| Spectral Centroid | Center of mass of spectrum. | 소리의 밝기 중심입니다. | 밝고 날카로운 곡 구분 | Y |
| Spectral Rolloff | Frequency below which most energy exists. | 에너지 대부분이 몰린 주파수 경계입니다. | 톤의 밝기와 밀도 판단 | Y |
| Zero Crossing Rate | Rate of sign changes in waveform. | 파형이 0을 지나는 빈도입니다. | 노이즈, 타격감, 거친 느낌 파악 | Y |
| MFCC | Mel-frequency cepstral coefficients. | 음색을 요약한 숫자 묶음입니다. | 비슷한 질감의 곡 찾기 | Y |
| Chroma | 12 pitch class energy. | 음의 높이 계열 분포입니다. | 키와 화성 호환성 분석 | Y |

## 주의

자동 추출 가능 여부는 기술적으로 가능하다는 뜻입니다. 현재 단계에서는 MP3 디코딩이나 고급 오디오 분석 패키지를 도입하지 않습니다.
