class D extends C {
  public D() {
    s39 = 1;
    s33 = 7;
    s34 = 4;
    s35 = 7L;
    s11 = 7L;
  }
  public void s31() {
    System.out.println("метод s31 в классе D");
    System.out.println(s39 + 4);
  }
  public void s29() {
    System.out.println("метод s29 в классе D");
    System.out.println(--s39);
  }
  public void s30() {
    System.out.println("метод s30 в классе D");
    System.out.println(s8[2] - s8[2]);
  }
  public static void s18() {
    System.out.println("метод s18 в классе D");
    System.out.println((s17 + 2));
  }
  public static void s9() {
    System.out.println("метод s9 в классе D");
    System.out.println(++s17);
  }
  public static void s5() {
    System.out.println("метод s5 в классе D");
    System.out.println(s15);
  }
  public static void s24() {
    System.out.println("метод s24 в классе D");
    System.out.println((s15 + 4));
  }
  public void s28(C r) {
    r.s30();
  }
  public void s28(D r) {
    r.s6();
  }
}
