class C {
  int s40;
  int s39;
  int s32;
  int s33;
  int s34;
  long s35;
  long s11;
  long s13;
  int[] s8 = {-1, 2, 3, -1};
  int[] s3 = {2, 2, -2, 2, -1};
  int[] s4 = {-2, -2, 0, 2, -3};
  static int s17;
  static int s15;
  static int s20;
  static int s26;
  static int s37;
  public C() {
    s40 = 4;
    s39 = 6;
    s32 = 3;
    s33 = 3;
    s34 = 9;
    s35 = 0L;
    s11 = 4L;
    s13 = 3L;
  }
  public void s31() {
    System.out.println("метод s31 в классе C");
    System.out.println(s33 + 4);
  }
  public void s29() {
    System.out.println("метод s29 в классе C");
    System.out.println(s20--);
  }
  public void s30() {
    System.out.println("метод s30 в классе C");
    System.out.println(s40 >> 1);
  }
  public void s6() {
    System.out.println("метод s6 в классе C");
    System.out.println(s8[2] + s8[1]);
  }
  public void s2() {
    System.out.println("метод s2 в классе C");
    System.out.println(++s17);
  }
  public void s7() {
    System.out.println("метод s7 в классе C");
    System.out.println(s40 - 2);
  }
  public static void s18() {
    System.out.println("метод s18 в классе C");
    System.out.println(s26);
  }
  public static void s9() {
    System.out.println("метод s9 в классе C");
    System.out.println((s26 + 4));
  }
  public static void s5() {
    System.out.println("метод s5 в классе C");
    System.out.println(s37);
  }
  public static void s24() {
    System.out.println("метод s24 в классе C");
    System.out.println((s37 - 1));
  }
  public void s28(C r) {
    r.s31();
  }
  public void s28(D r) {
    r.s29();
  }
}
