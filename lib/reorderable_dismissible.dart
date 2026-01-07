import 'package:flutter/material.dart';
import 'dart:ui';

class Task {
  final String id;
  final String title;
  final String description;
  final String imageUrl;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
  });
}

class ReorderableDismissibleList extends StatefulWidget {
  const ReorderableDismissibleList({super.key});

  @override
  State<ReorderableDismissibleList> createState() =>
      _ReorderableDismissibleListState();
}

class _ReorderableDismissibleListState
    extends State<ReorderableDismissibleList> {
  final List<Task> _tasks = [
    Task(
      id: '1',
      title: 'แร็กเก็ตเทนนิส',
      description:
          'Blade 98 Reverse 305g 98sq.in 16x19 | Clash 100 Reverse 295g 100sq.in 16x19 | Ultra 100 Reverse 300g. 100sq.in 16x19r เหมาะสำหรับผู้เล่นจริงจัง',
      imageUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSdEF0k-vDvABQ2ucGMWXKxqTbO9UVao0WqdA&s',
    ),
    Task(
      id: '2',
      title: 'ลูกเทนนิส Dunlpop all court',
      description: 'ลูกเทนนิส Dunlop all court คุณภาพมาตรฐานฝึกซ้อมและแข่งขัน',
      imageUrl:
          'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wCEAAkGBxMTEhUSExIVFhUVFRUVFxUVGBoXFRUXFRUYFxUVFRUYHSggGB4lGxcVITEhJSkrLi4uFx8zODMtNygtLisBCgoKDg0OGhAQGjUlHx8tLS4tKy8tLSsrLS4tMDItKystLS0tLTUtLSsrLS0tLS0tKy0tLS0tLS0tLS0tLS4rLf/AABEIAOEA4QMBIgACEQEDEQH/xAAcAAABBQEBAQAAAAAAAAAAAAAAAQIDBAUHBgj/xABBEAABAwIDBgQCCAMFCQAAAAABAAIDBBEFEiEGEzFBUWEHInGRUoEUFTKhscHR8CNC8SRygpPhJTM0NURUc4OS/8QAGgEBAQADAQEAAAAAAAAAAAAAAAECBAUDBv/EADARAAICAQMCBAYCAQUBAAAAAAABAhEDBBIxBSETFEGRIjJRYXGBUqFCM2Kx0eEV/9oADAMBAAIRAxEAPwDuKFV3h6o3h6oC0hVd4eqN4eqAtIVXeHqjeHqgLSFV3h6o3h6oC0hVd4eqN4eqAtIVXeHqgynqlgtIWe6uA5qM4j6rXlqsMeZIGohZX1ie6T6yPQrz8/p/5A1kLKGJdinjEB8Vvks46zBLiSBpIVJlRfg5P3h6rYUk+6BaQqu8PVG8PVUFpCq7w9Ubw9UBaQqu8PVG8PVAWkKrvD1RvD1QFpCq7w9UIBqEIQAhCEAIQhACEJHvAFyo2krYFUE1SB3Kqz1Bdw0H3lRbtcjU9Tr4cXuUldVOPDRROJPFGVLlXJyZ8k+8mWhEWTrJQF4lGkJMqehAMITS1S5U0hCEdlIyqeO/qksmlq9MeaeN/C6FF+CsB0OhVkFYhapIapze46Lq6bqnpl9yGuhRQVAcNFKuzGSkrjwQEIQsgCEIQAhCEAIQhACEIQAhCEAFZc0hce3JXaiWwsOJVQMA5rmdQWSaUIcevcqIw1Psn+VDXNXJ8s1zJe5Rt0WTzlStc1Xyr/kvcpGlspCWpuZqyekrmS9wNskCku1BLVPKfSaFkaAFIcvZJdqeSf8AJe4sYUwhTZm9kFoVWhk+JL3FkCjeFYIbzSENWL0E/wCS9yFRry03C2KWbO2/3d1nPjCkopMhtyP3FdHQ48uGVSa2v7kZpoSApV1yAhCEAIQhACEIQAhCEAyeTKLrNfUOdzt6JamXM4jkNP8AVI0Lga3WSnLbB0l/YEsU4Rp4Cc0LR7vkyQzKiykCWyy2lGZUmRSIARRQI8iXIE8BACbANsgsTilsrRSMsQGqRIptIR5Em6UlkpCm1AgLE0tUxTSsXEhAWKMtVghMIWD+wZXDy03Bstagqs414jj+qy3hRxSljsw+fcLZ0eslinTfZmLPRITY3ggEcDqnL6dO1aAIQhUAhCEAKCslyt7nQKdZte+7gOi1dZl8PE36vsCFgUwGiYwKSy+bSKF04FMJTJZ2saXOcGtaCXOcbAAakkngLLJclonaUpK8vPt7h7SQaphsbeUOcPdrSFBhPiDRVEogY94e42bnZYPPKxF7X72Xv4OSvlYs9fdF14PaXxJipJ3U+5fI5obctIDczgCG69iNeuikovEBstLPVCmla2FoPmsGya2s1/Dj8/wWXgZKUq7MWe4ulNl4fY3bd9dI5n0Uxta03lDy9gcC2zL5RqcxPyHVYmNeKj2SyRRUw8ji3NI45nWJDjuwNPQm/wCCyjpsjk413QtHU7hBIXkX7X5sPfWxRh7mNu6Mmwa5tt4CegBJ724rN2H22qK2QtfTsDQDmkYXAMv9lpBvmJ7ELHwJ7W64Fnv0hXNtofEt1PUSwNpw/dODQ4uIDtGk6WNtSR8uq9VsrjklVEZXwGIEjJc3zNI+1qB291J4Jxjua7CzfBRdeV2q22p6ItZJmfI4BwjZa4aSQHOJOgNisWTxL/hmZtDMYx/MSAL3tqcpHLWxNlI4MkkmlyW0dCJSEryWye3MNcXNa1zJGjMWOsQRpctcONiR7qCbxGomSyRPe5pjcWk5CWlzTYhtr34cVi8OS3Hb3RLR7JyYQsKk2woZCA2qiueRdlN9Dazra6hbWdeM4OPzKgMkCgmarahkavCSIy3g02hYeWo9CtNedppckjXcr2PodF6JfR9MzeJhp8xMQQhC6JQQhCACVjA3JPUrUqnWafRZkQXG6pPvGP7CJQEqSyUrmIyEK8n4m4g2PD5Wn7UwELQOJzHzn0DQ79lesK8LtvsXPXzscKlkcTGZWsLS5wcT53C1gbjL/wDK98G3xE5Okis8hsJBHFTVFdLGDu4yyPMbtcSPNpw1OQX/ALyxfDXDHS1sZI8sI3jzyGW4bd3c2PyK94fC9pjEbqyUgHMGADdB1iA7ISddeN+Xrf1uzmzUNHEYohfNcvc7Vz76eb5aW4LfyauCjLa7cv6MDgu0mIb+tmk0s+Vwa7llBDGEnoGgahe+21xRjaOCgo3CQyhjP4bw47tuUNbpxDtBryButxvhbQ3cXb1xL3OFn5coNjkAHEcRfjqt/A9laSlJdDC0OOhcbudb+87VTJqsT21/j6CjAw18eE4c0SFonMbn5ARmkmdyb1tdjb8OC5zRYAZ6CapaS6aOS5aDxjyjMS2+h1eb8bNPVdnx7Zmmq3MM7C4suGkOLTrxBI4hXsLwmGBmSKMMaTcgcyRYk9eC8oapRTa+Zu3/ANFo+eMLxOdsEtJHqyctvzNwWjyAc3AWPZddgMWD4frq+xPTeTFug7DygX5ALZpNkaOOTeRwNa4G4tew56Nvb000V/FcHgqGhk8TXhpuL8ja3EequbVQyNKu3L+4SPnujAnqWumlDGSyl8rzcNF3FzuJ53LR0uukT7ZudV09JQZJIwBnNnG4HEAm1g1ttepAXqxsbQj/AKWP2PX1U+G7NUsDzJDAxjiLEtHLiQBy5K5dViyPvHhdl6Eo4FiMpqat0sziBJMA7MPNGzPkt/haLWHw9l7zb7GqdtA2np3xuLwxmWMgiOMN10F7C1h/iPRe2rdi6OV5kfA3M4kuIu0km9ycpFzrxVd+wVAbf2cWF/5na36+bX5pLV4pOLafw+go5x4dUxhbPXyDLG2JzGkm2c/acB1+yB68F5EQvqZbMYXPldmsNbueXEc9P5te3Jd+xPZmCaFsDmfwm2sxpytFuFrdAsHCfDiCCdkzZJDu3BzWEi1xyLrXIvY2WePX47lN8vj9EpnPMTwCsln0oDFmDRlYLx6cXFzdOf3c127B6YxwxRucXOZGxpJ4ktaAT7hWXRhPy6LnajVPMkmuCpDrKNxUjSmPC05FKsgW/RS5mA9vvHFYUw7rRwR/lI6FdLpWTblcfqYmmhCF9EUEIQgKmJO8tupCpsVrEuA9fyVVoXz3UZPx/wBFQ8FO5Jl0pK0kygSm3SEIVsC3TZJA0FziAALknQADmTySkLA2+fbDav8A8D+X5LKC3SUfqDRON0zdDUwD/wBjB680+HHKZzxG2ohc9xyhrZGlxNr2ABudNV8/7A7E/WW9/jCIRFl/JnLs1+GotwXRNnPCv6LVQ1Jqs+6dfKI8ubyloFy424rfy6fBjuLn3X2IdIc5ZFVtZQxP3clXC144tLxcevT0XNfF3bKUymgpnFobZsrmmznudYiMHkBcXtxJsquB+DU0kYknqRC9wvkazO5pPJzsw14gge6mPSwUFPLKr4QOx4fiMMzc8MrJG/ExwcPu4KzJJYFx0ABJJ4AAXJP3r52xrCK3BqqORsoJeSWSNvlkAtmZI358NV2rDcZbV4f9IZpvIX5gP5Hhrg9uvGzrrDPplCpRdxfqUlZtbQcRW0/+Y39Vfo8Yp5jaKeKTS9mPa4265Qbr5x2H2Z+nzGDemO0bpLhodwLBaxI4h33LU2z2Pmwp8E0VQXF7iGvaMj2PbqOB1uFsS0WJT8NS+IWd5xHFYYLb2aOMOvlzuDc1uNrlUztJSf8Ad0/+az9V5GpwY43QUksku6eA4uIZmDnfYdYX0F2n3XOvEDYxuHCH+KZTLnA8mQNy5e5uTmWvi02LI9kp1Lv2/AbO6nH6S/8AxUH+Yz9VegnY5oc1wc1wu1wIIcORBGhXFtn/AAo+kU0NR9KyiVjXlu6Dst+TTm15rr2B4duKaKDNm3UbI81rXytAvbW1+Nl4anHhx9oSt33IX3+iZwSuKBZazaKAKRyXgmOXmyFd6v4Hxf8AL81Tl1VjBT/Ed3b+BW1091qImJtXQiyF9SBUIQqUp4kPKPX8iqYK0MQHkPqPxWawr57qarP+UVEosgFNHoi60NxRSUhQE0nVLA7PyK874g/8uq+f8B/Xpx/fRb+bqsPboXw6qABJ3LvUnkvXD/qR/KBwrY6DEnib6AZAQGbwMc1t9SG/aPHj3sum+HNNi7J3GuMpi3bgN49r7PzsI0BJ1Gb2KyvA+J4dVhzS0ERHgRfV40+9dXFuXH8Vv6/V1OWPavz6ko4DM4fX/wDHPl+nea/TeeS/bVvsvoG65b4p7ByVD/plK3NJYCWMcX5eD2dwABbnYWXmsK8RcSpmbqVrHFrbAzscJGhvEusQXWHXXgs8mPzeOEsb7pVQPY+OU7BQxtdYSOmaWDn5WuzO9iB8wneEkZ+qZC7g587hrbQNAPpqCvBfVuI4zUNkkBDbAZy0thjbfURg/aPpe/MhdspsLZT0Rpo9GxwPYCdLnIbuNuZOqxzOOLDHDdyu39gj5x2ZxGqgdJLSOLXNjJkc0NcWx5m3PmBsL5brewyKuxqoDJJwTGLlziG5GEi5ZG0DMfl0uVpeCNJ/bJRIw2NM9tnDykF8d2m/W4VfazBJ8Irmz05IiLs8TuIA/mhd2ANvQhdCWWLyygq3V2YO2YThrKaCOCP7EbQ0dT1J9Tc/Nc08bmXdSaaWl110ILOFtSTfh2C6Fs1jrK2nbO0Fp4PY77THgeZuvqLFc88a5HB1K1rSdJibAn4LBcbR7lq1u572D3mwDP8AZ1KOYhZoePNegsvObCsIw+lDgb7lmh/NegDh+C1szXiS/LKOcLqMn8UZkOK8G7Ap7cVE5SXTSdFi1ZGQyKzg3+8P90/iFWl7q7gTdXH0H5rb6fG9RExNe6EqF9WKBCEIUjqW3aR2Kx2LbKxpWWeR0K43Vsfyz/RUPCLpgS2XFsoOKhfonl1kjrI3YAHqpCQVGClfoCSbAXJ9BxSNgVw9ExvQLl+yG3c82ImOV39nndK2AWFgWG7crgLm4uNeoW7g+0M8mL1VG5wMMTA5jcouDaO/mtrq52hWzl0eSN36Kwe2DeVuv70UcsQJ1APqL2XkK3aWduMQ0N27l8Oc6XcXAPI83IeQL1lVUNjjdI82axpe48g1ouT7LylilDb/ALlaBIxikYVy2i2kxmtbJU0cULIA52Rkli+TLyFzqfYX0Whim1Ve+eLD6aOJtUY2yTvdd0cVxchtx0IN9ftW7r38lNSq1fr34/IOieyblvxtb93XgsF2orY6w0GIMjEkjXOgkiHleQCRpfUeU8bHRRYRtVVyYTVVby0Twl+U5QAAGscLjhfzFHpMi739PXmwdADNdLen6J7m9guVYrtnXCDDHRSRNkq2yZ3PaMmZrmtBPwgAkn0TsI2jxOsfNSRy0olhId9IYM0Tm2tkGhHEg37FZ+RyKO5tLn/mhZ1FMd6LmGymIYrWTSNNXGxtNM1koDG3eGvIcGeXgcrtT2XUHlauowvC6bTYGNTgkYE+Nuq8EQS/VQOcp5AoD3UkyEUrlr4G3yE9XfgseSy9DQx5WNHYH31XU6RC8rl9ECyhJZC+jAqEIQAszE47ODuv4rTUFbHmaR8wtXWYfFwuPqDKBStcmsKAvlXaZkPtdIW69f3xTQ7VGvELG0wOc0BYe2VHUzUkkNOG7ySzcznZQ1p+0b26afNbo1/RNLlnGeySl9AcprfDGoiihkp53yVEJY4ROIbE12hkLDcW1A9Qrf1XikNfPWQUsbvpDIw4SPbZjsjM7RZ9z52kLpgKcHX4FbX/ANDI18STLRy3EaDFDWwVzaNjpGU+RzN40MDy54IvmufKWle2wxtRVUcjK2EQSSCWMtY7NZjhlDgQTrqefJbo9f1TCf6/6LzyatzSW1KuGKOX4XT4xh8RpIKeOdgLt3LmFhmJN7FwI11seF+JU2JYHiUNTHiULI5J3RNZUQB1mkgBpyE2uCA09iNF0g+6dmsdf6LPz8m72rvz9/yKOfYHglZV1ra+vYId0x0cULSLi7SL6E6edx11Jt0WDS7OYrTU9Rh0cEckM7yd/vBwIDdQXAjQC+l+PFdgNk1pCq180+FXal9K4FHMcf2Emc3DaZjRJHA1zKiQEAAPewvygm50D7W7Lb8PcDqKN0sEsbDHe7KhuUOkHIPaPMeovwuR0XtA8cgld/T+qxnrpzh4b4/9slHjNhtnqimlrZJwAJ5i+MAg3bmebm3DRw0XruScHcklullrZsryy3sCN0volDTxBSHRMuvKwOeonFOe5QuKN2yD6aHM9otzF/QcV6QLNwan03h56D0Wovp+mYPDw2+ZEBCELpAEIQgBCEIDKrKbKbjgT7KrmW7IwEWKyaylLNeI68x6rgdQ0Ti98OPUpDex1Sh1lE4pub+q5CjJ8IpJw1unuN+PH5qsXa8ErpDfivSOmyy4iwWGy8ikcRa9j6qs53O6aZL8yvRaLM1wWyyHcj78vVPEg4KnvOyN4eFivaHT3fxSQssmS3Lin5gRfT9VSuT+iYXctPdTJolFdpoF7MOaJD+/zVLe+iRshPALGOki+zmhZdLx8kNd0VMutxH7+ScJuyw8nJv5l7kLGbl25fvRNI1UIluePyS51HoZv1XuCUnkU1/3Jl0XWL0WZL5QLmUlNEXuyj59gomxuOjQT6Lew+jEbdftHifyWzotBOeT412RiWWNA0HJOQAhfUIAhCEAITDIk3iAkQo96m75ATJCFBvk01CAfLSsItlA9OKxJ2ZXFvQrVNUFRrSCcw+a0ddvhi3Yl3RUVCE3IVKEpFl83PVZ3zIyI44ri/JOZCO9066AOuvRa0sk3y2wNdCP30TmRjolb+CW/dSwLw6eqa5o6C6dfvdN4KugGQdEpa0aW9kE6JM/f/RQCOjHbv1ULohdTOemhR0QhMA6fNNdGFPmTXFFEEOSy0MHpA67ncAbAd+pVSJhccrRqvQ0dMGNDfmT1K7vS8WRz3NvavYhMAlQhfQEBCEIAQhCAyHViiNcsZ0pUbpFLIbLq9QvxDush8hUL3FAaz8S7qu/FO6y3qF7ChDSkxdVpMcKz5YiqskBUBu0u0bL2ebd/wBVsxVLXi7XAjqDdc9npioIjLGbsc5p7FcvU9Mhkdw7P+gpHTcyXMvDUu087dJGB/ceU/p+C0YNrIyPM17T6XHuFyMnTs8P8b/BkpI9RdCxIdoIHcJG/PT8VZ+sWfE33WpLBNPui7jRulCzfpzfiHuEfWDeo91PDf0FmiUmdZn1mz4m+4/VRvxVg/nb7qrDJ8IlmvmSF6xDjDf5bu9B+qfHWl3JbMOn558RFmq6UKekpXSdh1VCmPZa9NIV1dP0pLvkf6FmpS07WCwHqeZ9VYVSJ5Vhrl2IxUVS4A9CAhZAEIQgBCEIDyRp1GaZe63TfhHsEbpvwj2ClEo8F9GTHU66BuW/CPYI3LfhHsEoUc8NMmGlXRty34R7BJuW/C32CUKObupEx1Gul7lvwj2CNy34W+wShRzA0CidhvZdU3LfhHsEblvwt9glCjkxwoKN2EDouu7hvwt9gjcN+FvsEolHH/qUdEw4GOi7HuG/C32CNw34W+wShtOPDAR0T24EF17cN+FvsEblvwt9gptQ2nJo8Bb0VuLBB0XTty34R7BLum/CPYK0Npz6DCQOSvQ4cByXs923oPZLkHQeyUWjzMVGrcdPZbmUdAjKOipTMbGpWhXso6IyjogKl0XVvKOiMo6ICpdF1byjojKOiAqXQreUdEIBUIQgBCEIAQhCAEIQgBCEIAQhCAEIQgBCEIAQhCAEIQgBCEIAQhCAEIQgBCEIAQhCA//Z',
    ),
    Task(
      id: '3',
      title: 'รองเท้าเทนนิส asics court FF 3',
      description: 'รองเท้าพื้นยึดเกาะดี รองรับการเคลื่อนไหวด้านข้าง',
      imageUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS0aAYwObKuGG2nWEmWCgiU3SoRjs3-1K9XRg&s',
    ),
    Task(
      id: '4',
      title: 'กระเป๋าเทนนิส',
      description: 'กระเป๋าเก็บแร็กเก็ตและอุปกรณ์ครบชุด',
      imageUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ9TDmvInop5RwaQMOPaRcaeb_GY13IUVgCGQ&s',
    ),
    Task(
      id: '5',
      title: 'เทปพันแร็กเก็ต (Grip)',
      description: 'เทปรับพื้นผิวจับเพื่อเพิ่มการยึดเกาะ',
      imageUrl:
          'https://contents.mediadecathlon.com/p2831910/sq/k/%E0%B8%81%E0%B8%A3%E0%B8%B4%E0%B8%9B%E0%B9%84%E0%B8%A1%E0%B9%89%E0%B9%80%E0%B8%97%E0%B8%99%E0%B8%99%E0%B8%B4%E0%B8%AA%E0%B8%A3%E0%B8%B8%E0%B9%88%E0%B8%99-%E0%B8%AA%E0%B8%B5%E0%B8%94%E0%B8%B3-8381719.jpg?f=480x480&format=auto',
    ),
    Task(
      id: '6',
      title: 'แผ่นลดแรงสั่น (Dampener)',
      description: 'ติดบนสตริงเพื่อช่วยลดแรงสั่นขณะตี',
      imageUrl:
          'https://th-live-01.slatic.net/p/822054f92bac2367c99812cf86747644.jpg',
    ),
  ];

  void _onReorder(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex -= 1;
      final task = _tasks.removeAt(oldIndex);
      _tasks.insert(newIndex, task);
    });
  }

  void _onDismissed(int index) {
    final task = _tasks[index];
    setState(() => _tasks.removeAt(index));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('ลบ ${task.title} แล้ว'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          '6 อุปกรณ์เทนนิสที่ควรมี',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 0, 197, 122),
        foregroundColor: const Color.fromARGB(255, 255, 255, 255),
        elevation: 0,
      ),
      body: ReorderableListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        itemCount: _tasks.length,
        onReorder: _onReorder,
        buildDefaultDragHandles: false,
        itemBuilder: (context, index) {
          final task = _tasks[index];

          return Dismissible(
            key: ValueKey(task.id),
            direction: DismissDirection.endToStart,
            onDismissed: (_) => _onDismissed(index),
            background: _buildDeleteBackground(),
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                leading: SizedBox(
                  width: 115,
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image(
                          image: ResizeImage(
                            NetworkImage(task.imageUrl),
                            width: 150,
                            height: 150,
                          ),
                          width: 65,
                          height: 65,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, progress) {
                            if (progress == null) return child;
                            return Container(
                              width: 65,
                              height: 65,
                              color: Colors.grey[200],
                              child: const Center(
                                child: SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                              ),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                                width: 65,
                                height: 65,
                                color: Colors.grey[300],
                                child: const Icon(
                                  Icons.image,
                                  color: Colors.grey,
                                ),
                              ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: Colors.blueAccent.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            '${index + 1}',
                            style: const TextStyle(
                              color: Colors.blueAccent,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                title: Text(
                  task.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
                subtitle: Text(task.description),
                trailing: ReorderableDragStartListener(
                  index: index,
                  child: const Icon(Icons.drag_indicator, color: Colors.grey),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDeleteBackground() {
    return Container(
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 25),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.redAccent,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Icon(Icons.delete_sweep, color: Colors.white, size: 28),
    );
  }
}
