class Student {

    public Student(String rollNum, String name, int number) {
        this.rollNum = rollNum;
        this.name = name;
        this.number = number;
    }

    private String rollNum;
    private String name;
    private int number;
    private int age;

    public String getRollNum() {
        return this.rollNum;
    }

    public String getName() {
        return this.name;
    }

    public int getNumber() {
        return this.number;
    }
        public int getAge() {
        return this.age;
    }
}

public class Demo {
    public static void main(String[] args) {
        Student s1 = new Student("101", "Rohan", 784111512);
        System.out.println("==================================");
        System.out.println("The name of student is: " + s1.getName());
        System.out.println("The roll number of student is: " + s1.getRollNum());
        System.out.println("The contact number of student is: " + s1.getNumber());
        System.out.println("The age of student is: " + s1.getAge());
        System.out.println("==================================");

    }
}
